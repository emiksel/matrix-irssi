# MATRIX 5.2.0 FINAL for Irssi. This is the entire script.
# Irssi reads scripts into a string. Keep its eval short and let Perl
# compile the main body from a filehandle in this same script package.
# The local INC hook serves only this open stream. No helper file, cached
# module, external process or allocator setting survives the load.
use strict;
use warnings;
{
    my $path = __FILE__;
    open my $source, '<:raw', $path or die "MATRIX cannot reopen $path: $!\n";
    my $line;
    while (defined($line = <$source>)) {
        last if $line =~ /\A__END__\r?\n\z/;
    }
    die "MATRIX source marker missing in $path\n" unless defined $line;
    my $unit = 'Matrix/Embedded520.pm';
    local $INC{$unit};
    delete $INC{$unit};
    local @INC = (sub {
        return () unless $_[1] eq $unit;
        return $source;
    }, @INC);
    require $unit;
}
1;
__END__
#!perl
#line 29 "matrix-5.2.0.pl"
use strict;
use warnings;
use utf8;
use bytes ();

use Irssi 20100403;
use Irssi::TextUI;
use Irssi::Irc;
use POSIX qw(strftime);
use Time::HiRes qw(time);
use IO::Handle;
use Fcntl qw(O_RDONLY O_WRONLY O_NONBLOCK O_CREAT O_EXCL);
use Encode qw(decode FB_CROAK);
use Scalar::Util qw(refaddr);

# O_NOFOLLOW is optional on non-Unix systems. On supported Unix-like systems it
# closes the symlink race when the optional nicklist FIFO is opened.
my $MATRIX_O_NOFOLLOW = eval { Fcntl::O_NOFOLLOW() } || 0;

our $VERSION = '5.2.0';
our $MATRIX_RELEASE = $VERSION;

# Data-only reload handoff lives in Irssi's persistent namespace, not the script
# package removed on unload. No handlers, timers or native wrappers survive.
# A single snapshot is consumed on the next load; AWAY state expires after five
# minutes. Stale pending WHO leaves discovery paused until reconnect.
# Nothing is serialized to config or disk; process exit discards the handoff.
# IRC identity folding is ASCII plus the server's advertised CASEMAPPING.
# Do not use Unicode lc(): RFC1459 also equates []\\^ with {}|~.
sub matrix_irc_casefold {
    my ($server, $text) = @_;
    $text = '' unless defined $text;
    my $mapping = $server ? (eval { $server->isupport('CASEMAPPING') } // '') : '';
    $mapping = lc($mapping || 'rfc1459');
    $text =~ tr/A-Z/a-z/;
    if ($mapping ne 'ascii') {
        $text =~ tr/[]\\/{}|/;
        $text =~ tr/^/~/ unless $mapping eq 'strict-rfc1459';
    }
    return $text;
}

sub matrix_tag_casefold {
    my ($tag, $text) = @_;
    my $server = defined($tag) && length($tag) ? Irssi::server_find_tag($tag) : undef;
    return matrix_irc_casefold($server, $text);
}

sub matrix_connection_identity {
    my ($server) = @_;
    return '' unless $server && $server->{_irssi};
    return join(':', $server->{_irssi}, $server->{connect_time} // 0,
        $server->{real_connect_time} // 0);
}
# Window teardown can still expose a connected-looking server after Irssi
# removed it from the live server list. Do not rebuild its state from a late
# window event, even if a different connection now has the same tag.
sub matrix_connection_is_current {
    my ($server) = @_;
    return 0 unless $server && $server->{connected} && length($server->{tag} // '');
    my $current = Irssi::server_find_tag($server->{tag});
    return 0 unless $current && $current->{connected} && $current->{_irssi};
    return matrix_connection_identity($server) eq matrix_connection_identity($current);
}

our %IRSSI = (
    authors     => 'mxl',
    contact     => 'oskar@ipv4.pl',
    name        => 'matrix',
    description => 'Integrated sidebar-only IRC interface with automatic network/channel navigation, hardened mouse/keyboard controls, Matrix transitions, MAP statistics and an embedded SCREEN/FIFO nicklist',
    license     => 'GPLv2 (embedded nicklist component by Wouter Coekaerts)',
    commands    => 'findnick nickmenu inbox pin unpin collapse expand matrixhelp matrixformats matrixundo matrixfind nickalign gaway autoaway mute unmute hide unhide matrixnetnext matrixnavup matrixnavdown matrixnavleft matrixnavright matrixmouse matrix pmclear pmunread pmtest prvguard netbars clientsreset clientsmap nicklist',
);

# Preserve native settings and usable pre-load status bars. A saved MATRIX
# layout or an earlier empty bar must fall back to native Irssi defaults when
# the script unloads, rather than restoring callbacks which no longer exist.
my $pmu_previous_autocreate_own_query;
my %matrix_user_bound;
our $matrix_writing_bind;
my $matrix_bindings_suspended = 0;
my %matrix_format_overlay;
my %matrix_format_custom;
my %matrix_saved_key_bindings;
my %matrix_saved_event_formats;
my %matrix_saved_statusbars;
my %matrix_runtime_statusbars_at_load;
my $matrix_saved_event_formats_complete = 0;
my $matrix_saved_statusbars_from_matrix = 0;
my $matrix_public_state_snapshotted = 0;
my $matrix_mouse_raw_bindings_installed = 0;
my $matrix_unloading = 0;
my %matrix_whois_pending;
my $matrix_unload_started = 0;
my $matrix_legacy_statusbars_cleaned = 0;

# Visual state is session-local: never persist message metadata in config.
my %matrix_pm_last_incoming;
# The last exchange belongs to an open query, independently of acknowledgement.
my %matrix_pm_last_chat;
my %matrix_pm_recent;
my $matrix_pm_sequence = 0;
my %matrix_pm_page_offset;
my $MATRIX_PM_PAGE_SIZE = 10;
my %matrix_visual_pending;
my $matrix_visual_expire_timer;
my %matrix_visual_waiting_query;
my $matrix_visual_age_signature = '';
my $matrix_visual_history_signature = '';
my %matrix_mentions;
my $matrix_inbox = '';
my $matrix_inbox_page = 0;
my $matrix_nick_menu;
my $matrix_menu;
our $matrix_menu_applying;
my $matrix_menu_last_click;
my $matrix_privacy = 0;
# Aggregate new, accepted messages only for the current mask interval.
# No nick, channel name, or message body is kept in these counters.
my %matrix_private_activity;
my $matrix_privacy_mouse_guard = 0;

my %matrix_private_views;
my $matrix_restore_tag;
my $matrix_style = 'classic';
my $matrix_term_palette = ($ENV{TERM} // '') =~ /(?:256|direct|truecolor)/i ? 1 : 0;
my $matrix_has_palette = $matrix_term_palette;
my $matrix_colour_mode = 'auto';
my $matrix_author_timer;
sub matrix_colour_mode_read {
    my $value=lc(Irssi::settings_get_str('matrix_colours') // '');
    $value='auto' unless $value eq '16' || $value eq '256';
    my $before=$matrix_colour_mode;
    $matrix_colour_mode=$value;
    $matrix_has_palette=$value eq 'auto' ? $matrix_term_palette : ($value eq '256' ? 1 : 0);
    return $value ne $before;
}
# Fields: Irssi accent, bright SGR, base ANSI foreground, RGB-cube palette,
# and the 16-colour fallback for the dim and bright ends of a trail.
my %matrix_styles = (
    classic => ['%G', '92', 32, [28,40,157], '%g','%G'],
    neon    => ['%G', '92', 32, [34,46,194], '%g','%G'],
    minimal => ['%W', '97', 37, [242,250,255], '%K','%w'],
    ice     => ['%C', '96', 36, [25,81,195], '%c','%C'],
    amber   => ['%Y', '93', 33, [130,214,229], '%y','%Y'],
);

# One option table for the settings, menu, status and command parser.
# No terminal escape sequences or arbitrary colour names from /SET.
my @matrix_star_options = (
    ['colour',     'Colour',     [qw(style green neon ice amber pink violet white)]],
    ['brightness', 'Brightness', [qw(normal soft bright)]],
    ['frequency',  'Frequency',  [qw(normal rare often)]],
    ['speed',      'Twinkle speed',    [qw(normal slow fast)]],
    ['density',    'Star density',    [qw(normal light heavy)]],
);
my %matrix_star_choices = map { $_->[0] => $_->[2] } @matrix_star_options;
# Only entries in this registry can be loaded from a profile. No Irssi
# account, alias, channel key, raw terminal prefix, or command is imported.
{
my @fields = (
    ['matrix', 'matrix_controls', 'str', 'off'],
    ['matrix', 'matrix_style', 'str', 'classic'],
    ['matrix', 'matrix_privacy_effect', 'str', 'rain'],
    ['matrix', 'matrix_privacy_effect_enabled', 'bool', 1],
    ['matrix', 'matrix_channel_effect_enabled', 'bool', 1],
    ['matrix', 'matrix_rain_colour', 'str', 'style'],
    ['matrix', 'matrix_rain_speed', 'str', 'normal'],
    ['matrix', 'matrix_rain_density', 'str', 'normal'],
    ['matrix', 'matrix_motion_enabled', 'bool', 1],
    ['matrix', 'matrix_channel_effect', 'str', 'rain'],
    ['matrix', 'matrix_nick_alignment', 'str', 'right'],
    ['network_statusbars', 'matrix_clock_seconds', 'bool', 1],
    ['network_statusbars', 'matrix_blink_numbers', 'bool', 1],
    ['network_statusbars', 'matrix_panel_accents', 'bool', 1],
    ['pm_unread', 'pm_unread_max_nicks', 'int', 5],
    ['pm_unread', 'pm_unread_orphan_seconds', 'int', 5],
    ['pm_unread', 'pm_focus_sent_messages', 'bool', 1],
    ['prv_guard', 'prv_guard_enabled', 'bool', 1],
    ['prv_guard', 'prv_guard_mass_limit', 'int', 4],
    ['prv_guard', 'prv_guard_mass_window', 'time', '1sec'],
    ['prv_guard', 'prv_guard_mass_block_time', 'time', '60sec'],
    ['prv_guard', 'prv_guard_auto_close_flood_queries', 'bool', 1],
    ['prv_guard', 'prv_guard_auto_close_delay', 'time', '200ms'],
    ['prv_guard', 'prv_guard_identity_cap', 'int', 256],
    ['prv_guard', 'prv_guard_sender_limit', 'int', 8],
    ['prv_guard', 'prv_guard_sender_window', 'time', '3sec'],
    ['prv_guard', 'prv_guard_sender_block_time', 'time', '60sec'],
    ['prv_guard', 'prv_guard_max_queries', 'int', 40],
    ['prv_guard', 'prv_guard_allow_masks', 'str', ''],
    ['prv_guard', 'prv_guard_purge_batch', 'int', 100],
    ['prv_guard', 'prv_guard_purge_delay', 'time', '50ms'],
    ['prv_guard', 'prv_guard_ctcp_mode', 'str', 'strict'],
    ['prv_guard', 'prv_guard_ctcp_sender_limit', 'int', 3],
    ['prv_guard', 'prv_guard_ctcp_sender_window', 'time', '10sec'],
    ['prv_guard', 'prv_guard_ctcp_sender_block_time', 'time', '60sec'],
    ['prv_guard', 'prv_guard_ctcp_mass_limit', 'int', 4],
    ['prv_guard', 'prv_guard_ctcp_mass_window', 'time', '1sec'],
    ['prv_guard', 'prv_guard_ctcp_mass_block_time', 'time', '60sec'],
    ['prv_guard', 'prv_guard_ctcp_block_new_dcc', 'bool', 1],
    ['prv_guard', 'prv_guard_ctcp_allow_ping_version', 'bool', 1],
    ['prv_guard', 'prv_guard_ctcp_reply_window', 'time', '15sec'],
    ['matrix', 'matrix_colours', 'str', 'auto'],
    ['matrix', 'matrix_nick_colours', 'str', 'off'],
    ['matrix', 'matrix_nick_overrides', 'str', ''],
    ['network_statusbars', 'network_statusbars_away_notice_enabled', 'bool', 1],
    ['network_statusbars', 'network_statusbars_away_notice_include_reason', 'bool', 0],
    ['network_statusbars', 'network_statusbars_away_store_message_text', 'bool', 1],
    ['network_statusbars', 'network_statusbars_auto_away_enabled', 'bool', 0],
    ['network_statusbars', 'network_statusbars_auto_away_idle', 'time', '3600sec'],
    ['matrix', 'matrix_away_pm_notice', 'bool', 0],
    ['matrix', 'matrix_away_pm_report', 'bool', 1],
    ['matrix', 'matrix_away_reason', 'str', ''],
    ['matrix', 'matrix_away_reply', 'str', ''],
    ['matrix', 'matrix_cycle_kick', 'bool', 0],
    ['matrix', 'matrix_cycle_alone', 'bool', 0],
    ['matrix', 'matrix_cycle_delay', 'int', 5],
    ['matrix', 'matrix_whois_output', 'str', 'status'],
    ['network_statusbars', 'network_statusbars_sidebar_auto_width', 'bool', 1],
    ['network_statusbars', 'network_statusbars_sidebar_width', 'int', 34],
    ['network_statusbars', 'network_statusbars_order', 'str', 'IRCnet IRCnet2'],
    ['network_statusbars', 'network_statusbars_oper_marker', 'bool', 1],
    ['network_statusbars', 'matrix_pinned_channels', 'str', ''],
    ['network_statusbars', 'matrix_timed_mutes', 'str', ''],
    ['network_statusbars', 'network_statusbars_muted_channels', 'str', ''],
    ['network_statusbars', 'matrix_mouse_enabled', 'bool', 1],
    ['network_statusbars', 'matrix_mouse_offset', 'int', 2],
    ['network_statusbars', 'matrix_mouse_confirm_close', 'bool', 1],
    ['network_statusbars', 'matrix_enabled', 'bool', 1],
    ['network_statusbars', 'matrix_screen_transition_enabled', 'bool', 1],
    ['network_statusbars', 'matrix_transition_mode', 'str', 'window'],
    ['network_statusbars', 'matrix_duration_ms', 'int', 360],
    ['network_statusbars', 'matrix_cursor_style', 'str', 'underscore'],
    ['network_statusbars', 'matrix_screen_input_enabled', 'bool', 1],
    ['network_statusbars', 'matrix_input_enabled', 'bool', 1],
    ['network_statusbars', 'matrix_input_flash_ms', 'int', 35],
    ['network_statusbars', 'matrix_input_paste_bypass', 'bool', 1],
    ['matrix', 'matrix_order_autosave', 'bool', 1],
    ['nicklist', 'matrix_list_colours', 'str', 'follow'],
    ['nicklist', 'matrix_list_op', 'str', 'red'],
    ['nicklist', 'matrix_list_halfop', 'str', 'yellow'],
    ['nicklist', 'matrix_list_voice', 'str', 'green'],
    ['nicklist', 'matrix_list_normal', 'str', 'grey'],
    ['nicklist', 'matrix_nick_sort', 'str', 'rank'],
    ['nicklist', 'matrix_list_auto_width', 'bool', 0],
    ['nicklist', 'matrix_list_max_width', 'int', 24],
    ['nicklist', 'nicklist_width', 'int', 16],
    ['nicklist', 'nicklist_height', 'int', 24],
    ['nicklist', 'nicklist_automode', 'str', 'SCREEN'],
    (map { ['matrix', 'matrix_stars_'.$_->[0], 'str', $_->[2][0]] } @matrix_star_options),
);
my (%type, %factory, $original, $suspended, $startup_error);
my $session_label = '';
my $current = '';
my $limit = 1024 * 1024;
my $dir = Irssi::get_irssi_dir() . '/matrix';
my $file = "$dir/profiles.json";
my %options = (
    matrix_style => [keys %matrix_styles],
    matrix_controls => [qw(full off)],
    matrix_cursor_style => [qw(underscore block)],
    matrix_transition_mode => [qw(window join)],
    matrix_nick_alignment => [qw(left right)],
    matrix_colours => [qw(auto 16 256)],
    matrix_nick_colours => [qw(mixed style classic neon ice amber off)],
    matrix_list_colours => [qw(follow default mixed ranks)],
    (map { ('matrix_list_'.$_ => [qw(red green yellow cyan blue pink white grey dim)]) } qw(op halfop voice normal)),
    matrix_nick_sort => [qw(rank activity)],
    matrix_whois_output => [qw(status active)],
    matrix_channel_effect => [qw(stars rain)],
    matrix_privacy_effect => [qw(stars rain)],
    matrix_rain_colour => $matrix_star_choices{colour},
    matrix_rain_speed => [qw(slow normal fast)],
    matrix_rain_density => [qw(light normal heavy)],
    prv_guard_ctcp_mode => [qw(off limit strict block)],
    nicklist_automode => [qw(SCREEN OFF)],
    (map { ('matrix_stars_'.$_->[0] => $_->[2]) } @matrix_star_options),
);

my %range = (
    matrix_cycle_delay => [2,60],
    matrix_duration_ms => [180,900],
    matrix_input_flash_ms => [20,120],
    matrix_mouse_offset => [0,20],
    matrix_list_max_width => [4,80],
    nicklist_width => [4,80],
    nicklist_height => [1,1000],
    network_statusbars_sidebar_width => [20,80],
);

sub matrix_profile_get {
    my ($key) = @_;
    my $t = $type{$key};
    return Irssi::settings_get_bool($key) ? 1 : 0 if $t eq 'bool';
    return int(Irssi::settings_get_int($key)) if $t eq 'int';
    return int(Irssi::settings_get_time($key)) if $t eq 'time';
    return Irssi::settings_get_str($key) // '';
}

sub matrix_profile_snapshot {
    return {map { $_ => matrix_profile_get($_) } keys %type};
}

sub matrix_profile_put {
    my ($values) = @_;
    for my $k (sort keys %type) {
        my $v = $values->{$k};
        next if !defined($v) || matrix_profile_get($k) eq $v;
        my $t = $type{$k};
        if ($t eq 'bool') { Irssi::settings_set_bool($k,$v); }
        elsif ($t eq 'int') { Irssi::settings_set_int($k,$v); }
        elsif ($t eq 'time') { Irssi::settings_set_time($k,$v.'ms'); }
        else { Irssi::settings_set_str($k,$v); }
        die "Irssi did not accept $k.\n" unless matrix_profile_get($k) eq $v;
    }
}

sub matrix_profile_name {
    return defined($_[0]) && !ref($_[0]) && $_[0] =~ /\A[a-z0-9][a-z0-9_-]{0,15}\z/;
}

sub matrix_profile_check {
    my ($p) = @_;
    die "Invalid settings object.\n" unless ref($p) eq 'HASH';
    for my $k (keys %$p) {
        if ($k eq 'explicit_auto_width') {
            die "Invalid width preference.\n" unless !ref($p->{$k}) && ($p->{$k}//0) eq '1';
            next;
        }
        if ($k eq 'auto_save') {
            die "Invalid Auto Save mode.\n" unless defined($p->{$k}) && !ref($p->{$k}) && $p->{$k} =~ /\A[01]\z/;
            next;
        }
        die "Unknown profile field.\n" unless exists $type{$k};
        my $v = $p->{$k};
        my $error = "Invalid value for $k.\n";
        die $error if !defined($v) || ref($v) || length($v)>131072 || $v =~ /[\x00-\x1f\x7f]/;
        if ($type{$k} eq 'bool') {
            die $error unless $v =~ /\A[01]\z/;
        } elsif ($type{$k} ne 'str') {
            die $error unless $v =~ /\A(?:0|[1-9][0-9]{0,9})\z/ && $v <= 2147483647;
            die $error if $range{$k} && ($v < $range{$k}[0] || $v > $range{$k}[1]);
        } elsif ($k eq 'matrix_away_reason' || $k eq 'matrix_away_reply') {
            my $text=$v;
            utf8::encode($text) if utf8::is_utf8($text);
            die $error if length($text)>220;
        } elsif ($options{$k}) {
            if ($k eq 'nicklist_automode') {
                $v = length($v) ? uc($v) : 'OFF';
            } else {
                $v = lc $v;
            }
            # Read the retired control layout without rejecting the rest of a profile.
            $v = 'off' if $k eq 'matrix_controls' && $v eq 'compact';
            $p->{$k} = $v;
            die $error unless grep { $_ eq $v } @{$options{$k}};
        }
    }
}

# A saved copy of the old factory layout is indistinguishable from an
# intentional 11..24 range. Mark only new saves of that exact choice.
sub matrix_legacy_width {
    my ($p) = @_;
    return ($p->{matrix_list_auto_width}//0) eq '1'
        && ($p->{nicklist_width}//0) eq '11'
        && ($p->{matrix_list_max_width}//0) eq '24';
}

# Irssi returns byte strings. JSON contains text, including non-ASCII
# network names. Reject malformed UTF-8 rather than silently changing it.
sub matrix_profile_text {
    my ($p) = @_;
    my %copy = %$p;
    for my $k (keys %copy) {
        next unless $type{$k} eq 'str';
        my $v = $copy{$k};
        if (!utf8::is_utf8($v)) {
            die "Invalid UTF-8 in $k.\n" unless utf8::decode($v);
        }
        $copy{$k} = $v;
    }
    $copy{explicit_auto_width} = 1 if matrix_legacy_width(\%copy);
    return \%copy;
}

sub matrix_profile_values {
    my ($db,$name) = @_;
    my $saved = length($name) ? ($db->{profiles}{$name} or die "No profile named $name.\n") : {};
    my %p = (%factory, %$saved);
    # Profiles from before the Away menu inherited these preferences from Irssi.
    for my $k (grep { /^network_statusbars_(?:auto_)?away_/ } keys %factory) {
        $p{$k} = $original->{$k} if !exists($saved->{$k}) && defined($original->{$k});
    }
    # Validate metadata too, before removing it from the Irssi settings.
    # Work on a copy: normalization must not modify the on-disk snapshot.
    eval { matrix_profile_check(\%p); 1 } or die "Profile $name. ".$@;
    # Apply the new default in memory, never edit an inactive profile.
    my $explicit = delete $p{explicit_auto_width};
    if (!$explicit && matrix_legacy_width($saved)) {
        @p{qw(matrix_list_auto_width nicklist_width)} = @factory{qw(matrix_list_auto_width nicklist_width)};
    }
    delete $p{auto_save};
    for my $k (keys %p) {
        utf8::encode($p{$k}) if $type{$k} eq 'str' && utf8::is_utf8($p{$k});
    }
    return \%p;
}

sub matrix_profile_dir {
    my ($create) = @_;
    my @st = lstat $dir;
    if (!@st) {
        die "Cannot inspect matrix directory.\n" unless $!{ENOENT};
        return 0 unless $create;
        unless (mkdir($dir,0700)) {
            die "Cannot create matrix directory.\n" unless $!{EEXIST};
        }
        @st = lstat $dir;
    }
    die "Expected a private matrix directory (0700).\n"
        unless @st && Fcntl::S_ISDIR($st[2]) && $st[4] == $< && !($st[2] & 0077);
    return 1;
}

sub matrix_custom_count {
    my ($profiles) = @_;
    return scalar(keys %$profiles) - (exists $profiles->{default} ? 1 : 0);
}

sub matrix_profile_read {
    my ($revision) = @_;
    my $empty = {version=>1,active=>'',profiles=>{}};
    return $empty unless matrix_profile_dir(0);
    my @st = lstat $file;
    return $empty if !@st && $!{ENOENT};
    die "Unsafe profiles.json (expected a private, regular file).\n"
        unless @st && Fcntl::S_ISREG($st[2]) && $st[4] == $< && $st[3]==1
            && !($st[2]&0077) && $st[7] <= $limit;
    sysopen(my $h,$file,O_RDONLY|O_NONBLOCK|$MATRIX_O_NOFOLLOW) or die "Cannot open profiles.json.\n";
    my @opened = stat $h;
    die "Profile file changed during open.\n" unless @opened && $opened[0]==$st[0] && $opened[1]==$st[1];
    my $raw = '';
    while (length($raw)<=$limit) {
        my $n = sysread($h,my $part,16384);
        next if !defined($n) && $!{EINTR};
        die "Cannot read profiles.json.\n" unless defined $n;
        last unless $n;
        $raw .= $part;
    }
    close $h;
    require JSON::PP;
    my $db = eval { JSON::PP->new->utf8->max_depth(6)->max_size($limit)->decode($raw) };
    die "Invalid profiles.json. Original file left intact.\n"
        unless ref($db) eq 'HASH' && keys(%$db)==3 && ($db->{version}//'') eq '1'
            && ref($db->{profiles}) eq 'HASH' && matrix_custom_count($db->{profiles})<=64
            && defined($db->{active}) && !ref($db->{active})
            && ($db->{active} eq '' || exists $db->{profiles}{$db->{active}});
    for my $name (keys %{$db->{profiles}}) {
        die "Invalid profile name.\n" unless matrix_profile_name($name);
        # The file structure is shared. Check individual preferences only
        # when reading that profile, leaving other records untouched.
        my $entry = $db->{profiles}{$name};
        die "Invalid settings object.\n" unless ref($entry) eq 'HASH';
    }
    $$revision = $raw if $revision;
    return $db;
}

sub matrix_profile_write {
    my ($db) = @_;
    die "Up to 64 profiles plus default are supported.\n"
        if matrix_custom_count($db->{profiles})>64;
    require JSON::PP;
    require File::Temp;
    my $bytes = JSON::PP->new->utf8->canonical->pretty->encode($db);
    die "Profile storage limit reached.\n" if length($bytes)>$limit;
    my ($fh,$path) = File::Temp::tempfile('.matrix-XXXXXXXX',DIR=>$dir,UNLINK=>0);
    my $ok = eval {
        binmode $fh, ':raw' or die;
        print {$fh} $bytes or die;
        $fh->flush && $fh->sync or die;
        close $fh or die;
        rename $path,$file or die;
        1;
    };
    if (!$ok) {
        unlink $path;
        die "Cannot commit profiles.json. Previous file left intact.\n";
    }
}

sub matrix_profile_current { return length($current) ? $current : 'default'; }
sub matrix_profile_label { return $session_label || (length($current) ? $current : '(factory)'); }
sub matrix_profile_selected { return length($current) && $current eq $_[0]; }
sub matrix_profile_error {
    my ($error) = @_;
    $error = 'Cannot open or save the profile.' unless defined($error)
        && $error =~ /\A[A-Za-z0-9_., ()-]{1,140}\n?\z/;
    chomp $error;
    Irssi::print('MATRIX: '.$error, Irssi::MSGLEVEL_CLIENTERROR());
}
sub matrix_profile_names {
    my $db = matrix_profile_read();
    return sort keys %{$db->{profiles}};
}

# Retain the directory handle until the atomic update is complete.
sub matrix_profile_lock {
    my ($create) = @_;
    die "Profiles changed. Reopen the menu.\n" unless matrix_profile_dir($create);
    sysopen(my $lock,$dir,O_RDONLY|$MATRIX_O_NOFOLLOW) or die "Cannot open matrix directory.\n";
    flock($lock,Fcntl::LOCK_EX()|Fcntl::LOCK_NB()) or die "Profiles are busy. Try again.\n";
    return $lock;
}

# Storage policy belongs to one named record. Factory settings and native
# Irssi configuration never carry this switch.
my ($profile_record,$profile_live,$profile_timer);
my $profile_busy = 0;
sub matrix_auto_on { return length($current) && $profile_record && $profile_record->{auto_save} ? 1 : 0; }
sub matrix_auto_cancel {
    Irssi::timeout_remove($profile_timer) if defined $profile_timer;
    undef $profile_timer;
}
sub matrix_auto_track {
    my ($db) = @_;
    matrix_auto_cancel();
    $profile_record = length($current) ? $db->{profiles}{$current} : undef;
    $profile_live = matrix_auto_on() ? matrix_profile_snapshot() : undef;
}
sub matrix_profile_equal {
    my ($left,$right) = @_;
    return 0 unless $left && $right && keys(%$left)==keys(%$right);
    for my $k (keys %$left) {
        return 0 unless exists($right->{$k}) && $left->{$k} eq $right->{$k};
    }
    return 1;
}

# An ordinary flush never changes the active name or recreates a deleted
# record. Compare the saved state under the lock before replacing it.
sub matrix_auto_commit {
    my ($enable) = @_;
    my $toggle = defined $enable;
    return 1 unless $toggle || matrix_auto_on();
    return 1 if $suspended || $profile_busy || $matrix_unloading;
    return 1 if $toggle && length($current) && ($enable ? 1 : 0) == matrix_auto_on();
    matrix_auto_cancel();
    my $create = $toggle && $enable && !length($current) && !$session_label && !$startup_error;
    unless ($create || length($current)) {
        matrix_profile_error("Save or load a profile first.\n");
        return 0;
    }
    my $live = matrix_profile_snapshot();
    return 1 if !$toggle && matrix_profile_equal($profile_live,$live);
    my $on = $toggle ? $enable : 1;
    my $ok = eval {
        my $lock = matrix_profile_lock($create);
        my $db = matrix_profile_read();
        if ($create) {
            die "Save or load a profile first. Existing profiles kept.\n"
                if length($db->{active}) || exists $db->{profiles}{default};
        } elsif ($db->{active} ne $current ||
            !matrix_profile_equal($profile_record,$db->{profiles}{$current})) {
            undef $profile_record;
            undef $profile_live;
            $current = '';
            $session_label = '(unsaved)';
            die "Active profile changed on disk. Reload it or save a new name.\n";
        }
        matrix_profile_check($live);
        my $entry = matrix_profile_text($live);
        $entry->{auto_save}=1 if $on;
        $db->{active} = 'default' if $create;
        $db->{profiles}{$db->{active}} = $entry;
        matrix_profile_write($db);
        $current = $db->{active};
        matrix_auto_track($db);
        1;
    };
    if (!$ok) {
        matrix_profile_error($@);
        return 0;
    }
    return 1;
}
sub matrix_auto_flush_pending { return !defined($profile_timer) || matrix_auto_commit(); }
sub matrix_auto_timer {
    undef $profile_timer;
    matrix_auto_commit();
}
sub matrix_auto_queue {
    return if !matrix_auto_on() || $profile_busy || $suspended || $matrix_unloading || defined $profile_timer;
    $profile_timer = Irssi::timeout_add_once(150,'matrix_auto_timer',0);
}
sub matrix_setting_bool {
    my $ok = Irssi::settings_set_bool($_[0],$_[1]);
    matrix_auto_queue();
    return $ok;
}
sub matrix_setting_int {
    my $ok = Irssi::settings_set_int($_[0],$_[1]);
    matrix_auto_queue();
    return $ok;
}
sub matrix_setting_str {
    my $ok = Irssi::settings_set_str($_[0],$_[1]);
    matrix_auto_queue();
    return $ok;
}
sub matrix_auto_before_reload { matrix_auto_commit(); }

# Call under the profile lock. A failed write must also restore live settings.
sub matrix_profile_activate {
    my ($db,$op,$name,$before) = @_;
    my $next = $op eq 'import' ? { %$original } : matrix_profile_values($db,$name);
    matrix_profile_check($next) if $op eq 'import';
    my $already_saved = $op eq 'load' && $db->{active} eq $name;
    $db->{active} = $name;
    my $changed = $op ne 'save';
    my $commit = eval {
        if ($changed) {
            matrix_profile_put($next);
            matrix_profile_refresh($before);
        }
        matrix_profile_write($db) unless $op eq 'import' || $already_saved;
        1;
    };
    unless ($commit) {
        my $error = $@;
        if ($changed) {
            my $failed = matrix_profile_snapshot();
            matrix_profile_put($before);
            matrix_profile_refresh($failed);
        }
        die $error;
    }
    if ($changed) { matrix_apply_away_timer(); matrix_cycle_settings(); }
    $session_label = $op eq 'import' ? '(imported)' : '';
    $current = $name;
    matrix_auto_track($db);
}

# Deleting a loaded profile switches to the saved default in the same commit.
# Never copy preferences from the deleted record into a missing default.
sub matrix_profile_edit {
    my ($op,$name,$new,$expected) = @_;
    return if $matrix_privacy || $matrix_unloading || $suspended;
    return if $profile_busy;
    return matrix_profile_error("Cannot delete or rename default.\n")
        if defined($name) && lc($name) eq 'default';
    my $deleting = $op eq 'delete';
    return unless $deleting || matrix_auto_commit();
    my ($startup,$switched);
    $profile_busy = 1;
    my $ok = eval {
        die "Invalid profile action.\n" unless $deleting || $op eq 'rename';
        die "Invalid profile name.\n" unless matrix_profile_name($name)
            && ($deleting || matrix_profile_name($new));
        my $lock = matrix_profile_lock(0);
        my $revision;
        my $db = matrix_profile_read(\$revision);
        my $profiles = $db->{profiles};
        die "Profiles changed. Reopen the menu.\n"
            if $deleting && (!defined($expected) || !defined($revision) || $revision ne $expected);
        die "No profile named $name.\n" unless exists $profiles->{$name};
        $startup = $db->{active} eq $name;
        if ($deleting) {
            $switched = $current eq $name;
            die "Active profile changed. Reload your profile first.\n"
                if length($current) && $switched != $startup;
            delete $profiles->{$name};
            if ($startup) {
                $profiles->{default} //= matrix_profile_text(\%factory);
                $db->{active} = 'default';
            }
        } else {
            die "Active profile changed. Reload your profile first.\n"
                if $current eq $name && (!$startup || !matrix_profile_equal($profile_record,$profiles->{$name}));
            die "Choose a different name.\n" if $name eq $new;
            die "Profile $new already exists. Choose another name.\n" if exists $profiles->{$new};
            $profiles->{$new} = delete $profiles->{$name};
        }
        if ($switched) {
            matrix_profile_activate($db,'delete','default',matrix_profile_snapshot());
        } else {
            $db->{active} = $new if !$deleting && $startup;
            matrix_profile_write($db);
            if (!$deleting && $current eq $name) {
                $current = $new;
                matrix_auto_track($db);
            }
        }
        1;
    };
    my $error = $@;
    $profile_busy = 0;
    return matrix_profile_error($error) unless $ok;
    my $msg = !$deleting ? "Renamed profile $name to $new."
        : $switched ? "Deleted profile $name. Loaded default."
        : $startup ? "Deleted profile $name. Next start uses default."
        : "Deleted profile $name. Live settings unchanged.";
    netbar_navigation_notice('MATRIX: '.$msg);
}

sub matrix_profile_run {
    my ($op,$name,$new_slot,$expected) = @_;
    return if $matrix_privacy || $matrix_unloading || $suspended;
    return if $profile_busy;
    $name //= '';
    # A reload of the current name must read the stored copy before any
    # delayed setting change can replace it. Flush when switching away.
    return unless (($op eq 'save' || $op eq 'load') && $name eq $current) || matrix_auto_commit();
    matrix_auto_cancel();
    $profile_busy = 1;
    my $ok = eval {
        die "Unknown profile action.\n" unless $op =~ /\A(?:load|save|reset|import)\z/;
        die "Use 1 to 16 letters, digits, underscores or hyphens.\n"
            unless $op eq 'reset' || $op eq 'import' || matrix_profile_name($name);
        my $lock = matrix_profile_lock(1);
        my $revision;
        my $db = matrix_profile_read(\$revision);
        die "Profiles changed. Reopen the menu.\n"
            if defined($expected) && $expected ne ($revision // '');
        my $before = matrix_profile_snapshot();
        if ($op eq 'save') {
            die "Profile already exists. Reopen the menu to confirm.\n"
                if $new_slot && exists $db->{profiles}{$name};
            matrix_profile_check($before);
            my $previous = $db->{profiles}{$name};
            matrix_profile_check({ %$previous }) if $previous;
            my $keep_auto = $previous && $previous->{auto_save};
            $db->{profiles}{$name} = matrix_profile_text($before);
            $db->{profiles}{$name}{auto_save}=1 if $keep_auto;
        } elsif ($op eq 'reset') {
            $name = 'default';
            $db->{profiles}{$name} = matrix_profile_text(\%factory);
        } elsif ($op eq 'import') {
            $name = '';
        }
        matrix_profile_activate($db,$op,$name,$before);
        1;
    };
    my $error = $@;
    $profile_busy = 0;
    return matrix_profile_error($error) unless $ok;
    my $msg = $op eq 'save' ? "Saved profile $name." : $op eq 'load' ? "Loaded profile $name."
        : $op eq 'import' ? 'Imported Irssi preferences for this session. Save a profile to keep them.'
        : 'Factory settings restored to default. Auto Save off. Other profiles kept.';
    netbar_navigation_notice('MATRIX: '.$msg);
}

# Keep the separate Irssi /SAVE path independent. Restore pre-load values
# for its duration, then return to the exact live settings, including edits.
sub matrix_profile_suspend {
    return if $suspended;
    matrix_auto_commit();
    $suspended = matrix_profile_snapshot();
    matrix_profile_put($original);
}
sub matrix_profile_resume {
    return unless $suspended;
    matrix_profile_put($suspended);
    undef $suspended;
}
sub matrix_profile_restore_original {
    matrix_profile_put($original) if $original;
}
sub matrix_profile_boot {
    matrix_auto_cancel();
    undef $profile_record;
    undef $profile_live;
    $session_label = '';
    $original = matrix_profile_snapshot();
    $current = '';
    $startup_error = '';
    my $loaded = eval {
        my $db = matrix_profile_read();
        matrix_profile_put(matrix_profile_values($db, $db->{active}));
        $current = $db->{active};
        matrix_auto_track($db);
        1;
    };
    if (!$loaded) {
        $startup_error = $@;
        matrix_profile_put(\%factory);
    }
}
sub matrix_profile_announce {
    matrix_profile_error($startup_error) if $startup_error;
    Irssi::print("MATRIX: Active profile $current.") if length $current;
}
sub matrix_profile_reread {
    return if $suspended || $matrix_unloading;
    matrix_profile_boot();
    matrix_profile_refresh($original);
    matrix_apply_away_timer();
    matrix_cycle_settings();
    matrix_profile_announce();
}

for my $f (@fields) {
    my ($group,$key,$t,$default) = @$f;
    $type{$key} = $t;
    if ($t eq 'str') { Irssi::settings_add_str($group,$key,$default); }
    elsif ($t eq 'int') { Irssi::settings_add_int($group,$key,$default); }
    elsif ($t eq 'bool') { Irssi::settings_add_bool($group,$key,$default); }
    elsif ($t eq 'time') {
        Irssi::settings_add_time($group,$key,$default);
        $default = $1 * ($2 eq 'sec' ? 1000 : 1) if $default =~ /\A(\d+)(ms|sec)\z/;
    }
    $factory{$key} = $default;
}
matrix_profile_boot();
}
matrix_colour_mode_read();

my $matrix_rain_colour = 'style';
my %matrix_effect_tints = (
    green  => $matrix_styles{classic},
    neon   => $matrix_styles{neon},
    ice    => $matrix_styles{ice},
    amber  => $matrix_styles{amber},
    pink   => ['%M','95',35,[126,205,218]],
    violet => ['%B','94',34,[61,141,183]],
    white  => ['%W','97',37,[244,251,255]],
);
my %matrix_star_settings;
sub matrix_stars_read {
    my $changed = 0;
    for my $opt (@matrix_star_options) {
        my ($key,undef,$choices) = @$opt;
        my $value = lc(Irssi::settings_get_str("matrix_stars_$key") // '');
        $value = $choices->[0] unless grep { $_ eq $value } @$choices;
        $changed = 1 if ($matrix_star_settings{$key} // '') ne $value;
        $matrix_star_settings{$key} = $value;
    }
    return $changed;
}
matrix_stars_read();

sub matrix_stars_status {
    return join ', ', map { "$_->[0]=$matrix_star_settings{$_->[0]}" } @matrix_star_options;
}
sub matrix_command_stars {
    my ($arg) = @_;
    $arg = lc($arg // '');
    $arg =~ s/\A +| +\z//g;
    $arg =~ s/\Acolor /colour /;
    if ($arg eq 'on' || $arg eq 'off') {
        my $current = $matrix_privacy ? matrix_private_effect() : matrix_channel_effect();
        return if $arg eq 'off' && $current ne 'stars';
        my $choice = $arg eq 'on' ? 'stars' : 'off';
        return $matrix_privacy ? matrix_private_select($choice) : matrix_channel_select($choice);
    }
    if (length $arg && $arg ne 'status') {
        my ($key,$value) = split / +/, $arg, 2;
        my $choices = $matrix_star_choices{$key};
        unless ($choices && defined $value && grep { $_ eq $value } @$choices) {
            return if $matrix_privacy;
            return netbar_navigation_notice('MATRIX: /matrix stars ' .
                ($choices ? "$key " . join('|', @$choices) : 'colour|brightness|frequency|speed|density|on|off|status'));
        }
        matrix_setting_str("matrix_stars_$key",$value);
        matrix_overlay_sync();
    }
    return if $matrix_privacy || $matrix_menu_applying;
    my $state = matrix_channel_effect() ne 'stars' ? 'off' : matrix_motion_allowed() ? 'on' : 'paused';
    netbar_navigation_notice("MATRIX: Stars $state, " . matrix_stars_status());
}

sub matrix_load_style {
    my $setting = lc(Irssi::settings_get_str('matrix_style') // '');
    $matrix_style = exists $matrix_styles{$setting} ? $setting : 'classic';
}
matrix_load_style();

sub matrix_motion_allowed {
    return !$matrix_privacy && $matrix_style ne 'minimal'
        && Irssi::settings_get_bool('matrix_motion_enabled');
}
sub matrix_colour_code {
    my ($n) = @_;
    my $digits = '0123456789abcdefghijklmnopqrstuvwxyz';
    return '%X' . (1 + int(($n-16)/36)) . substr($digits,($n-16)%36,1)
        if $n >= 16 && $n <= 231;
    return '%W' if $n == 255;
    return '%w' if $n > 245;
    return '%K';
}
sub matrix_accent {
    return '%X1u' if $matrix_has_palette && $matrix_style eq 'neon';
    return $matrix_styles{$matrix_style}->[0];
}
sub matrix_accent_ansi {
    return '38;5;46' if $matrix_has_palette && $matrix_style eq 'neon';
    return $matrix_styles{$matrix_style}->[1];
}
sub matrix_trail {
    my $pal = $matrix_styles{$matrix_style};
    return $matrix_has_palette ? (map { matrix_colour_code($_) } @{$pal->[3]})
        : ($pal->[4],$pal->[5],'%W');
}




# Presentation only. Keep the same network + folded name across refnum swaps
# and reconnects. Never save hidden names, change windows or rewrite buffers.
my %matrix_hidden_channels;
my $matrix_hidden_label = '-- hide --';

sub matrix_channel_hidden {
    my ($channel) = @_;
    return 0 unless %matrix_hidden_channels && $channel && $channel->{server}
        && netbar_item_kind($channel) eq 'CHANNEL';
    return exists $matrix_hidden_channels{netbar_channel_key($channel->{server}, $channel->{name})};
}

my $matrix_mention_jump = 0;
# A temporary focus switch during sidebar resizing is not a request to jump.
my $netbar_sidebar_layout_guard = 0;

# Shared by PM rows and channel mentions. Both use the last incoming event
# of the relevant kind, independently of any first-unread bookmark.
sub matrix_pm_age_label {
    my ($stamp, $minutes) = @_;
    return '' unless defined($stamp) && $stamp > 0;
    my $seconds = int(time() - $stamp);
    return 'now' if $seconds < 60;
    return int($seconds / 60) . ($minutes // 'm') if $seconds < 3600;
    return int($seconds / 3600) . 'h' if $seconds < 86400;
    return int($seconds / 86400) . 'd';
}

sub matrix_window_scrolled {
    my ($window) = @_;
    return 1 if $matrix_privacy && $window && !netbar_sidebar_is_window($window);
    return 0 unless $window;
    my $view = eval { $window->view() };
    return $view && defined($view->{bottom}) && !$view->{bottom} ? 1 : 0;
}

sub matrix_visual_window_key {
    my ($window) = @_;
    return $window ? ($window->{_irssi} // refaddr($window) // '') : '';
}

sub matrix_history_label {
    my $window = Irssi::active_win();
    return '' unless matrix_window_scrolled($window);
    return '' if netbar_sidebar_is_window($window);
    my $count = $matrix_visual_pending{matrix_visual_window_key($window)} // 0;
    return 'History · ↓ Live' . ($count ? ' · New: ' . $count : '');
}

sub matrix_mentions_total {
    my $count = 0;
    $count += $_->{count} for values %matrix_mentions;
    return $count;
}

sub matrix_blue_alert_parts {
    my @parts;
    my $pm = matrix_pm_unread_total();
    my $mentions = matrix_mentions_total();
    push @parts, 'PM: ' . $pm if $pm;
    push @parts, 'Mentions: ' . $mentions if $mentions;
    my $history = matrix_history_label();
    push @parts, $history if length $history;
    return @parts;
}

sub matrix_alerts_redraw {
    # Under the mask this bar is all spaces. Updating it for every
    # history/PM change makes TextUI show the cursor during a burst.
    # Both lock and unlock explicitly repaint it once with current data.
    return if $matrix_unloading || $matrix_privacy;
    # Include the local calendar day while mentions are pending. The 1-second
    # MATRIX tick then forces exactly one redraw after midnight, so yesterday's
    # mention immediately gains its dd/mm date even if no new IRC event arrives.
    my $mention_day = %matrix_mentions
        ? strftime('%Y-%m-%d', localtime(time())) : '';
    my $signature = join('|', $mention_day, matrix_blue_alert_parts(), map {
        $_ . ':' . $matrix_mentions{$_}->{nick}
    } sort keys %matrix_mentions);
    return if $signature eq $matrix_visual_history_signature;
    $matrix_visual_history_signature = $signature;
    Irssi::statusbar_items_redraw('matrix_sidebar_blue_separator');
}

sub matrix_blue_bar_text {
    my ($width) = @_;
    return '' if $matrix_privacy;
    my @parts = matrix_blue_alert_parts();
    my $context = matrix_sidebar_context_label();
    # Sender and network/channel identify the latest unread mention whenever
    # they fit. Counts and the return-to-live hint take priority over details.
    if (%matrix_mentions) {
        my ($last_key) = sort { $matrix_mentions{$b}{last} <=> $matrix_mentions{$a}{last} } keys %matrix_mentions;
        my $latest = $matrix_mentions{$last_key};
        my $stamp = $latest->{last} // 0;
        my $last_time = '--:--';
        if ($stamp > 0) {
            my $today = strftime('%Y-%m-%d', localtime(time()));
            my $mention_day = strftime('%Y-%m-%d', localtime($stamp));
            $last_time = $mention_day eq $today
                ? strftime('%H:%M', localtime($stamp))
                : strftime('%d/%m %H:%M', localtime($stamp));
        }
        my $detail = 'Last: ' . $last_time . ' ' . (exists $matrix_hidden_channels{$last_key}
            ? $matrix_hidden_label
            : $latest->{nick} . ' @ ' . $latest->{tag} . '/' . $latest->{name});
        my $candidate = ' ' . join(' | ', $context, @parts, $detail);
        push @parts, $detail if matrix_text_width($candidate) <= $width;
    }
    my $suffix = @parts ? ' | ' . join(' | ', @parts) : '';
    my $room = $width - 1 - matrix_text_width($suffix);
    if ($room >= 3) {
        return ' ' . matrix_text_truncate_cells($context, $room) . $suffix;
    }
    # Narrow panes retain useful counts rather than clipping them after a long
    # channel name. Never write outside the native statusbar item.
    return matrix_text_truncate_cells(' ' . join(' | ', @parts), $width);
}

sub matrix_mentions_clear {
    my ($key) = @_;
    return unless defined($key) && delete $matrix_mentions{$key};
    matrix_alerts_redraw();
}

sub matrix_mentions_record {
    my ($channel, $window, $nick) = @_;
    my $server = $channel->{server};
    my $key = netbar_channel_key($server, $channel->{name});
    return unless length $key;
    my $state = $matrix_mentions{$key};
    unless ($state) {
        my $bookmark = 'matrix_mention_' . matrix_key_token($key);
        $window->print('%M── First unread mention ──', Irssi::MSGLEVEL_NEVER());
        my $view = eval { $window->view() };
        eval { $view->set_bookmark_bottom($bookmark) } if $view;
        $state = $matrix_mentions{$key} = {
            count => 0, bookmark => $bookmark,
            window_key => matrix_visual_window_key($window),
            tag => netbar_server_tag($server), name => $channel->{name},
        };
    }
    $state->{count}++;
    $state->{nick} = matrix_terminal_plain_text($nick);
    $state->{first} //= time();
    $state->{first_nick} //= $state->{nick};
    $state->{preview} //= matrix_inbox_preview($_[3]);
    $state->{last} = time();
    matrix_alerts_redraw();
}

sub matrix_mentions_focus {
    return if $matrix_privacy;
    my ($changed) = @_;
    return if $matrix_unloading || $matrix_mention_jump || $netbar_sidebar_layout_guard;
    my $window = Irssi::active_win();
    return unless $window && !netbar_sidebar_is_window($window);
    return if $changed && matrix_visual_window_key($changed) ne matrix_visual_window_key($window);
    my $item = $window->{active};
    return unless $item && $item->{server} && netbar_item_kind($item) eq 'CHANNEL';
    my $key = netbar_channel_key($item->{server}, $item->{name});
    my $state = $matrix_mentions{$key};
    return unless $state && $state->{count};
    my $view = eval { $window->view() };
    return unless $view;
    # Native bookmarks disappear when scrollback is pruned. Never retain or
    # dereference a Line pointer from an earlier message callback.
    my $line = eval { $view->get_bookmark($state->{bookmark}) };
    if ($line) {
        # The bookmark is on the divider printed immediately before the first
        # unread message. Prefer the actual message, including wrapped lines.
        # Irssi keeps its normal live view if the message already fits there.
        $matrix_mention_jump = 1;
        eval {
            my $first = $line->next() || $line;
            $view->scroll_line($first);
            $view->redraw();
        };
        $matrix_mention_jump = 0;
    }
    elsif (!$state->{missing_notice}) {
        $state->{missing_notice} = 1;
        $window->print('The first unread mention is no longer in this scrollback.',
            Irssi::MSGLEVEL_CLIENTNOTICE());
    }
    matrix_alerts_redraw();
}

# Runs before Irssi prints the incoming line, so the boundary is in the right
# place in scrollback. No scroll commands or extra windows are used.
sub matrix_visual_incoming {
    my ($server, $message, $nick, $address, $target, $is_action) = @_;
    return unless $server && defined($nick) && length($nick);
    return if pmu_is_own_nick($server, $nick);
    my $item = netbar_find_message_channel($server, $target);
    my $is_channel = $item || eval { $server->ischannel($target // '') } ? 1 : 0;
    my $level = $is_channel ? Irssi::MSGLEVEL_PUBLIC() : Irssi::MSGLEVEL_MSGS();
    $level |= Irssi::MSGLEVEL_ACTIONS() if $is_action;
    # The Perl binding expects a defined channel string, including for PMs.
    return if $server->ignore_check($nick, $address // '',
        $is_channel ? $target : '', $message, $level);
    if ($item) {
        return if netbar_channel_is_muted($server, $item->{name});
    }
    else {
        return if eval { $server->ischannel($target // '') };
        $item = eval { $server->query_find($nick) };
        unless ($item) {
            # Native query creation happens later in this message signal.
            # Finish at query-created, after its window exists but before the
            # first PM is printed. Never create/focus a query ourselves.
            $matrix_visual_waiting_query{pmu_unread_key($server, $nick)} =
                [matrix_connection_identity($server), $message, $nick, $address, $target, $is_action];
            # Irssi can open the query just after message irc action returns.
            $matrix_visual_expire_timer //= Irssi::timeout_add_once(
                20, 'matrix_visual_expire_pending', 0);
            return;
        }
    }
    return unless $item;
    my $window = eval { $item->window() };
    return unless $window;
    my $active = Irssi::active_win();
    my $key = matrix_visual_window_key($window);
    my $previous_chat;
    if (!$is_channel) {
        my $pm_key = pmu_unread_key($server, $nick);
        $previous_chat = $matrix_pm_last_chat{$pm_key};
        $matrix_pm_last_chat{$pm_key} = time();
    }
    my $live = $active && matrix_visual_window_key($active) eq $key
        && eval { $item->is_active() } && !matrix_window_scrolled($window);
    if ($live) {
        delete $matrix_visual_pending{$key};
        return;
    }
    unless ($matrix_visual_pending{$key}) {
        # Keep the fixed gap before the first unread PM separate from the
        # running age of the latest message in the sidebar.
        my $gap = matrix_pm_age_label($previous_chat, 'min');
        my $detail = length($gap) && $gap ne 'now' ? " · $gap since last chat" : '';
        $window->print("%K── New messages$detail ──", Irssi::MSGLEVEL_NEVER());
        if (!$is_channel && $item->{_irssi}) {
            my $view = eval { $window->view() };
            eval { $view->set_bookmark_bottom('matrix_pm_' . $item->{_irssi}) } if $view;
        }
    }
    matrix_mentions_record($item, $window, $nick, $message)
        if $is_channel && netbar_message_mentions_own_nick($server, $message);
    $matrix_visual_pending{$key} = ($matrix_visual_pending{$key} // 0) + 1;
}

sub matrix_visual_incoming_action { matrix_visual_incoming(@_, 1); }

sub matrix_visual_expire_pending {
    undef $matrix_visual_expire_timer;
    %matrix_visual_waiting_query = ();
}
sub matrix_visual_query_created {
    my ($query) = @_;
    return unless $query && $query->{server};
    my $key = pmu_unread_key($query->{server}, $query->{name});
    my $pending = delete $matrix_visual_waiting_query{$key};
    return unless $pending && shift(@$pending) eq matrix_connection_identity($query->{server});
    matrix_visual_incoming($query->{server}, @$pending);
}

sub matrix_visual_private_finished {
    my ($server, $message, $nick) = @_;
    delete $matrix_visual_waiting_query{pmu_unread_key($server, $nick)}
        if $server && defined($nick);
}

sub matrix_pm_note_reply {
    my ($server, $nick) = @_;
    return unless eval { $server->query_find($nick) };
    $matrix_pm_last_chat{pmu_unread_key($server, $nick)} = time();
}

sub matrix_visual_own_private_action {
    my ($server, $message, $target) = @_;
    return unless $server && defined($target);
    for my $nick (split /,/, $target) {
        next if $server->ischannel($nick);
        matrix_pm_note_reply($server, $nick);
        pmu_clear_query_name($server, $nick);
    }
}

sub matrix_visual_private_action {
    my ($server, $message, $nick, $address, $target) = @_;
    return unless $server;
    return if eval { $server->ischannel($target // '') };
    return if $server->ignore_check($nick, $address // '', '', $message,
        Irssi::MSGLEVEL_MSGS() | Irssi::MSGLEVEL_ACTIONS());
    pmu_signal_private_message(@_);
}

sub matrix_visual_forget_window {
    my ($window) = @_;
    delete $matrix_visual_pending{matrix_visual_window_key($window)} if $window;
    for my $key (keys %matrix_mentions) {
        matrix_mentions_clear($key)
            if $window && $matrix_mentions{$key}->{window_key} eq matrix_visual_window_key($window);
    }
}

sub matrix_visual_sync {
    return if $matrix_unloading || $matrix_mention_jump;
    my $window = Irssi::active_win();
    if ($window && !netbar_sidebar_is_window($window)
            && !matrix_window_scrolled($window)) {
        my $key = matrix_visual_window_key($window);
        if (delete $matrix_visual_pending{$key}) {
            netbar_clear_current_channel_activity();
            pmu_acknowledge_active_query($window, undef);
            netbar_schedule_refresh();
        }
    }
    matrix_alerts_redraw();
    my $ages = join('|', map {
        $_ . ':' . matrix_pm_age_label($matrix_pm_last_incoming{$_})
    } sort keys %matrix_pm_last_incoming);
    # Use the existing clock tick. Update the panel only when a displayed
    # age changes, including on idle channels with no new messages.
    $ages .= "\x1e" . join('|', map {
        $_ . ':' . matrix_pm_age_label($matrix_mentions{$_}->{last})
    } sort keys %matrix_mentions) if %matrix_mentions;
    if ($ages ne $matrix_visual_age_signature) {
        $matrix_visual_age_signature = $ages;
        pmu_redraw_statusbar();
    }
}

sub matrix_visual_server_disconnected {
    my ($server) = @_;
    my $prefix = lc(pmu_server_tag($server)) . "\0";
    delete $matrix_visual_waiting_query{$_}
        for grep { index($_, $prefix) == 0 } keys %matrix_visual_waiting_query;
    delete $matrix_pm_last_chat{$_}
        for grep { index($_, $prefix) == 0 } keys %matrix_pm_last_chat;
    delete $matrix_pm_last_incoming{$_}
        for grep { index($_, $prefix) == 0 } keys %matrix_pm_last_incoming;
    delete $matrix_pm_recent{$_}
        for grep { index($_, $prefix) == 0 } keys %matrix_pm_recent;
    delete $matrix_pm_page_offset{lc(netbar_network_name_for_server($server))};
    matrix_mentions_clear($_)
        for grep { lc($matrix_mentions{$_}->{tag}) eq lc(pmu_server_tag($server)) } keys %matrix_mentions;
}

# Transient, per-connection operations. A single short-lived scheduler
# checks the live membership again immediately before sending any PART.
{
my (%jobs,%quiet,%kick_quiet,%attempted,%sent_at,$timer,$options);
sub matrix_cycle_key {
    my ($s,$name) = @_;
    return matrix_connection_identity($s)."\0".matrix_irc_casefold($s,$name);
}
sub matrix_cycle_valid {
    my ($s,$name) = @_;
    return 0 unless matrix_connection_is_current($s) && defined $name
        && $name =~ /\A[#&!+][^\x00-\x20\x7f,]{1,198}\z/;
    return $s->ischannel($name) ? 1 : 0;
}
sub matrix_cycle_self {
    my ($s,$nick) = @_;
    return $s && defined($nick) && length($nick) && length($s->{nick}//'')
        && matrix_irc_casefold($s,$s->{nick}) eq matrix_irc_casefold($s,$nick);
}
sub matrix_cycle_delay {
    my $seconds = Irssi::settings_get_int('matrix_cycle_delay');
    return $seconds >= 2 && $seconds <= 60 ? $seconds : 5;
}
sub matrix_cycle_schedule {
    return if defined $timer || !%jobs || $matrix_unloading;
    $timer = Irssi::timeout_add_once(250,'matrix_cycle_tick',0);
}
sub matrix_cycle_enqueue {
    my ($s,$name,$kind,$id) = @_;
    return if $matrix_unloading || !matrix_cycle_valid($s,$name);
    my $k = matrix_cycle_key($s,$name);
    return if $kind eq 'check' && ($jobs{$k} || $attempted{$k});
    return if !exists($jobs{$k}) && keys(%jobs)>=512;
    $jobs{$k} = { tag=>$s->{tag}, conn=>matrix_connection_identity($s), name=>$name,
        stage=>$kind, item=>$id, due=>time()+($kind eq 'check' ? 0.2 : matrix_cycle_delay()) };
    matrix_cycle_schedule();
}
sub matrix_cycle_watch {
    my ($ch) = @_;
    return unless Irssi::settings_get_bool('matrix_cycle_alone') && $ch && $ch->{server};
    my $name = $ch->{name};
    return unless defined $name && $name =~ /\A[#&]/;
    matrix_cycle_enqueue($ch->{server},$name,'check',$ch->{_irssi});
}
sub matrix_cycle_disconnect {
    my ($s) = @_;
    my $conn=matrix_connection_identity($s);
    for my $h (\%jobs,\%quiet,\%kick_quiet,\%attempted) {
        delete $h->{$_} for grep { index($_,$conn."\0")==0 } keys %$h;
    }
    delete $sent_at{$conn};
}
# Store only window numbers and identities, never a native window across PART.
sub matrix_cycle_slot {
    my ($j,$ch) = @_;
    return unless $j && $ch;
    my $win = eval { $ch->window() } or return;
    my $active=Irssi::active_win();
    $j->{was_active}=1 if $active && (($active->{active}||{})->{_irssi}//'') eq $ch->{_irssi};
    my $n = $win->{refnum} // 0;
    return unless $n > 1 && !netbar_sidebar_is_window($win) && scalar(my @items = $win->items()) == 1;
    $j->{slot} = $n;
    my %after;
    for my $w (Irssi::windows()) {
        my $ref = $w->{refnum};
        next unless $ref > $n && !netbar_sidebar_is_window($w);
        $after{$ref} = $w->{_irssi};
    }
    $j->{after} = \%after;
}
sub matrix_cycle_return {
    my ($s,$key,$j) = @_;
    $j->{from_kick}=1 if $j->{stage} eq 'kick';
    $j->{stage} = 'return';
    $j->{due} = time()+30;
    $jobs{$key} = $j;
    matrix_cycle_schedule();
    # Irssi's automatic join preserves the current window. After our
    # own PART the old record is still live until its signal unwinds.
    if ($j->{from_kick}) {
        # window_auto_change also applies to native automatic joins. Limit
        # the override to synchronous window creation, never a network wait.
        my $change=Irssi::settings_get_bool('window_auto_change');
        Irssi::settings_set_bool('window_auto_change',0) if $change;
        my $ok=eval { $s->channels_join($j->{name},1); 1 };
        Irssi::settings_set_bool('window_auto_change',1) if $change;
        if (!$ok) {
            delete $jobs{$key};
            netbar_navigation_notice('MATRIX: Could not start rejoin. Check the channel in Status.');
        }
    } else { $s->send_raw('JOIN '.$j->{name}); }
}
sub matrix_cycle_restore {
    my ($j,$ch) = @_;
    my $win = eval { $ch->window() } or return;
    my $n = $j->{slot} // 0;
    my $end = $win->{refnum} // 0;
    if ($n > 1 && $end > 1 && $n != $end && !netbar_sidebar_is_window($win)
        && scalar(my @items = $win->items()) == 1) {
        # Only undo the contiguous shift made by automatic window renumbering.
        # Leave unrelated windows and explicit user reordering alone.
        if (!Irssi::window_find_refnum($n)) {
            $win->set_refnum($n);
        } elsif ($end > $n && $end-$n <= scalar(keys %{$j->{after}})) {
            my @shift;
            for (my $r=$n; $r<$end; $r++) {
                my $w = Irssi::window_find_refnum($r);
                last unless $w && $w->{_irssi} eq ($j->{after}{$r+1}//'');
                push @shift,$r;
            }
            if (@shift == $end-$n) {
                $win->set_refnum($_) for reverse @shift;
            }
        }
    }
    netbar_schedule_refresh();
    # A kick keeps the original window. Never activate a channel on
    # receipt of delayed NAMES, even if it used to be the active one.
    return if $j->{from_kick} || !$j->{was_active} || $matrix_privacy || $matrix_menu
        || length(Irssi::parse_special('$L') // '');
    netbar_focus_item($ch);
}
sub matrix_cycle_joined {
    my ($ch) = @_;
    return unless %jobs && $ch && $ch->{server} && $ch->{joined};
    my $key=matrix_cycle_key($ch->{server},$ch->{name});
    return unless $jobs{$key} && $jobs{$key}{stage} eq 'return';
    my $j=delete $jobs{$key};
    return unless $j->{due} >= time() && matrix_connection_is_current($ch->{server});
    matrix_cycle_restore($j,$ch);
}
sub matrix_cycle_kick {
    my ($s,$name,$nick) = @_;
    return unless matrix_cycle_self($s,$nick) && matrix_cycle_valid($s,$name);
    my $key = matrix_cycle_key($s,$name);
    delete $jobs{$key};
    delete $attempted{$key};
    return unless Irssi::settings_get_bool('matrix_cycle_kick');
    matrix_cycle_enqueue($s,$name,'kick',undef);
    return unless $jobs{$key};
    # One pending JOIN per actual KICK. Let the first two use the configured
    # delay. Space subsequent returns out instead of losing the event.
    my $burst=$kick_quiet{$key};
    my $count=$burst && $burst->{until}>time() ? $burst->{count}+1 : 1;
    $jobs{$key}{kick_count}=$count>6 ? 6 : $count;
    if ($count>=3) {
        my $pause=matrix_cycle_delay() * (2 ** ($count-2));
        $jobs{$key}{due}=time()+($pause>60 ? 60 : $pause);
    }
    matrix_cycle_slot($jobs{$key},$s->channel_find($name));
}
sub matrix_cycle_join {
    my ($s,$name,$nick) = @_;
    return unless %jobs || %attempted;
    return unless matrix_cycle_valid($s,$name);
    my $key = matrix_cycle_key($s,$name);
    if (matrix_cycle_self($s,$nick)) {
        delete $jobs{$key} if $jobs{$key} && $jobs{$key}{stage} =~ /\A(?:kick|alone|leaving)\z/;
    } else {
        delete $attempted{$key};
        delete $jobs{$key} if $jobs{$key} && $jobs{$key}{stage} =~ /\A(?:check|alone)\z/;
    }
}
sub matrix_cycle_cancel_part {
    my ($data,$s,$item) = @_;
    return unless %jobs && $s;
    my ($name) = split ' ',($data//'');
    $name = $item->{name} if $item && (!defined($name) || !$s->ischannel($name));
    for my $ch (split /,/,($name//'')) {
        my $key = matrix_cycle_key($s,$ch);
        delete $jobs{$key};
        delete $attempted{$key};
    }
}
sub matrix_cycle_part {
    my ($s,$name,$nick) = @_;
    return unless matrix_cycle_self($s,$nick) && matrix_cycle_valid($s,$name);
    my $key=matrix_cycle_key($s,$name);
    my $job=delete $jobs{$key};
    if ($job && $job->{stage} eq 'leaving' && $job->{due}>=time()) {
        # Only a confirmed PART from our own cycle may schedule the return.
        matrix_cycle_return($s,$key,$job);
    } else {
        delete $attempted{$key};
    }
}
sub matrix_cycle_alone {
    my ($s,$ch) = @_;
    return unless $ch && $ch->{joined} && $ch->{names_got} && !$ch->{left}
        && $ch->{ownnick} && !$ch->{ownnick}{op} && !$ch->{chanop};
    return if length($ch->{key}//'') || ($ch->{mode}//'') =~ /\A[^ ]*[ik]/;
    my @n = $ch->nicks();
    return @n==1 && matrix_cycle_self($s,$n[0]{nick});
}
sub matrix_cycle_tick {
    undef $timer;
    return if $matrix_unloading;
    my $now=time();
    delete $quiet{$_} for grep { $quiet{$_} <= $now } keys %quiet;
    delete $kick_quiet{$_} for grep { $kick_quiet{$_}{until} <= $now } keys %kick_quiet;
    for my $key (keys %jobs) {
        my $j = $jobs{$key} or next;
        next if $j->{due} > $now;
        delete $jobs{$key};
        next if $j->{stage} eq 'leaving' || $j->{stage} eq 'return';
        my $s=Irssi::server_find_tag($j->{tag});
        my $name=$j->{name};
        next unless matrix_cycle_valid($s,$name) && matrix_connection_identity($s) eq $j->{conn};
        my $ch=$s->channel_find($name);
        my $kick=$j->{stage} eq 'kick';
        if ($kick) {
            next if $ch || !Irssi::settings_get_bool('matrix_cycle_kick');
        } else {
            next unless Irssi::settings_get_bool('matrix_cycle_alone') && !$attempted{$key}
                && $ch && $ch->{_irssi} eq $j->{item} && matrix_cycle_alone($s,$ch);
            if ($j->{stage} eq 'check') {
                $j->{stage}='alone';
                $j->{due}=$now+matrix_cycle_delay();
                $jobs{$key}=$j;
                next;
            }
        }
        next if !$kick && ($quiet{$key}//0)>$now;
        if (($sent_at{$j->{conn}}//0)+1 > $now) {
            $j->{due}=$now+1;
            $jobs{$key}=$j;
            next;
        }
        $sent_at{$j->{conn}}=$now;
        $quiet{$key}=$now+60;
        if ($kick) {
            my $count=$j->{kick_count}//1;
            $kick_quiet{$key}={until=>$now+60,count=>$count};
            matrix_cycle_return($s,$key,$j);
        } else {
            matrix_cycle_slot($j,$ch);
            $attempted{$key}=1;
            $j->{stage}='leaving';
            $j->{due}=$now+20;
            $jobs{$key}=$j;
            $s->send_raw('PART '.$name);
        }
    }
    matrix_cycle_schedule();
}
sub matrix_cycle_settings {
    return if $matrix_unloading;
    my $alone=Irssi::settings_get_bool('matrix_cycle_alone');
    my $kick=Irssi::settings_get_bool('matrix_cycle_kick');
    my $signature=join(':',$alone,$kick,matrix_cycle_delay());
    return if defined($options) && $signature eq $options;
    $options=$signature;
    for my $key (keys %jobs) {
        my $mode=$jobs{$key}{stage};
        next if $mode eq 'leaving' || $mode eq 'return';
        if ($mode eq 'kick' && $kick) {
            $jobs{$key}{due}=time()+matrix_cycle_delay();
        } else { delete $jobs{$key}; }
    }
    if ($alone) { matrix_cycle_watch($_) for Irssi::channels(); }
    else { %attempted=(); }
}
sub matrix_cycle_stop {
    Irssi::timeout_remove($timer) if defined $timer;
    undef $timer;
    %jobs=(); %attempted=(); %sent_at=(); %quiet=(); %kick_quiet=();
}
}

sub matrix_visual_signals {
    return (
        ['window changed', \&matrix_overlay_focus, 0],
        ['window item changed', \&matrix_overlay_focus, 0],
        ['gui print text finished', \&matrix_overlay_changed, 0],
        (map { [$_, \&matrix_overlay_invalidate, 0] }
            ('gui page scrolled', 'gui window resized', 'mainwindow resized', 'terminal resized',
             'setup changed', 'command redraw', 'command clear', 'command scrollback',
             'command window hidelevel', 'key refresh_screen', 'command nickalign')),
        ['window changed', \&matrix_privacy_sync, 1],
        ['window item changed', \&matrix_privacy_sync, 1],
        ['print text', \&matrix_privacy_print, 1],
        ['nicklist remove', \&matrix_nick_cancel_stale, 1],
        ['nicklist changed', \&matrix_nick_cancel_stale, 1],
        ['print format', \&matrix_public_nick_stash, 1],
        ['message kick', \&matrix_cycle_kick, 1],
        ['message join', \&matrix_cycle_join, 0],
        ['message part', \&matrix_cycle_part, 1],
        ['channel joined', \&matrix_cycle_joined, 0],
        ['channel joined', \&matrix_cycle_watch, 0],
        ['channel sync', \&matrix_cycle_watch, 0],
        ['nicklist remove', \&matrix_cycle_watch, 0],
        ['nick mode changed', \&matrix_cycle_watch, 0],
        ['server disconnected', \&matrix_cycle_disconnect, 1],
        ['command part', \&matrix_cycle_cancel_part, 1],
        ['setup changed', \&matrix_cycle_settings, 0],
        ['command whois', \&matrix_whois_manual, 1],
        ['print format', \&matrix_whois_format, 1],
        ['event 318', \&matrix_whois_done, 0],
        ['event 401', \&matrix_whois_done, 0],
        ['server disconnected', \&matrix_whois_disconnect, 0],
        ['gui render line text', \&matrix_public_nick_render, 0],
        ['window destroyed', \&matrix_privacy_forget, 1],
        ['message public', \&matrix_visual_incoming, 1],
        ['message private', \&matrix_visual_incoming, 1],
        ['message irc action', \&matrix_visual_incoming_action, 1],
        ['message irc action', \&matrix_visual_private_action, 0],
        ['message private', \&matrix_visual_private_finished, 0],
        ['query created', \&matrix_visual_query_created, 0],
        ['message irc own_action', \&matrix_visual_own_private_action, 0],
        ['gui page scrolled', \&matrix_visual_sync, 0],
        ['window changed', \&matrix_mentions_focus, 1],
        ['window changed automatic', \&matrix_mentions_focus, 1],
        ['window item changed', \&matrix_mentions_focus, 1],
        ['window changed', \&matrix_visual_sync, 0],
        ['window item changed', \&matrix_visual_sync, 0],
        ['window destroyed', \&matrix_visual_forget_window, 0],
        ['server disconnected', \&matrix_visual_server_disconnected, 0],
    );
}

sub matrix_config_unescape {
    my ($value) = @_;
    return '' unless defined $value;
    # Decode once: a literal backslash followed by n must not become a newline.
    my %escapes = (n => "\n", r => "\r", t => "\t", '"' => '"', '\\' => '\\');
    $value =~ s/\\([nrt"\\])/$escapes{$1}/ge;
    return $value;
}

sub matrix_read_persisted_config {
    my $dir = eval { Irssi::get_irssi_dir() } || '';
    return '' unless length $dir;
    my $path = eval { Irssi::get_irssi_config() } || $dir . '/config';
    return '' unless -f $path && -r $path;

    open my $fh, '<', $path or return '';
    local $/;
    my $text = <$fh>;
    close $fh;
    return defined($text) ? $text : '';
}

my $netbar_sidebar_theme_name = '';
my $netbar_sidebar_theme_ready = 0;
sub netbar_sidebar_prepare_black_theme;

sub matrix_extract_braced_block_at {
    my ($text, $open) = @_;
    return undef unless defined($text) && defined($open);
    return undef if $open < 0 || $open >= length($text);
    return undef unless substr($text, $open, 1) eq '{';

    my $depth = 0;
    my $quoted = 0;
    my $escaped = 0;
    my $comment = 0;
    for (my $i = $open; $i < length($text); $i++) {
        my $ch = substr($text, $i, 1);
        if ($comment) {
            $comment = 0 if $ch eq "\n";
            next;
        }
        if ($quoted) {
            if ($escaped) {
                $escaped = 0;
                next;
            }
            if ($ch eq '\\') {
                $escaped = 1;
                next;
            }
            if ($ch eq '"') {
                $quoted = 0;
            }
            next;
        }
        if ($ch eq '#') {
            $comment = 1;
            next;
        }
        if ($ch eq '"') {
            $quoted = 1;
            next;
        }
        if ($ch eq '{') {
            $depth++;
            next;
        }
        if ($ch eq '}') {
            $depth--;
            if ($depth == 0) {
                return substr($text, $open + 1, $i - $open - 1);
            }
        }
    }
    return undef;
}

sub matrix_find_named_config_block {
    my ($text, $name) = @_;
    return undef unless defined($text) && defined($name) && length($name);
    if ($text =~ /(?:^|[;\s])(?:\"\Q$name\E\"|\Q$name\E)\s*=\s*\{/mg) {
        my $open = pos($text) - 1;
        return matrix_extract_braced_block_at($text, $open);
    }
    return undef;
}

sub matrix_config_scalar {
    my ($block, $name) = @_;
    return undef unless defined($block) && defined($name);
    if ($block =~ /\b\Q$name\E\s*=\s*"((?:\\.|[^"\\])*)"\s*;/s) {
        return matrix_config_unescape($1);
    }
    if ($block =~ /\b\Q$name\E\s*=\s*([^;\s{}]+)\s*;/s) {
        return $1;
    }
    return undef;
}

# Return direct NAME = { ... } children in their original order. Advancing past
# every complete child block prevents nested item properties from being mistaken
# for siblings.
sub matrix_config_direct_named_blocks {
    my ($block) = @_;
    return () unless defined($block) && length($block);

    my @children;
    pos($block) = 0;
    while ($block =~ /(?:\A|[;\s])(?:"((?:\\.|[^"\\])*)"|([A-Za-z0-9_.:+\/-]+))\s*=\s*\{/mg) {
        my $name = defined($1) ? matrix_config_unescape($1) : $2;
        my $open = pos($block) - 1;
        my $inner = matrix_extract_braced_block_at($block, $open);
        last unless defined $inner;
        push @children, [ $name, $inner ];
        pos($block) = $open + length($inner) + 2;
    }
    return @children;
}

sub matrix_snapshot_statusbars_from_text {
    my ($text) = @_;
    return 0 unless defined($text) && length($text);

    my $statusbar = matrix_find_named_config_block($text, 'statusbar');
    return 0 unless defined $statusbar;
    my $default = matrix_find_named_config_block($statusbar, 'default');
    return 0 unless defined $default;

    my $found = 0;
    for my $bar (qw(window window_inact prompt topic)) {
        my $bar_block = matrix_find_named_config_block($default, $bar);
        next unless defined $bar_block;

        my %saved;
        for my $property (qw(disabled type placement position visible)) {
            my $value = matrix_config_scalar($bar_block, $property);
            $saved{$property} = $value if defined $value;
        }

        my $items_block = matrix_find_named_config_block($bar_block, 'items');
        my @items;
        if (defined $items_block) {
            for my $child (matrix_config_direct_named_blocks($items_block)) {
                my ($name, $item_block) = @$child;
                next unless defined($name)
                    && $name =~ /\A[A-Za-z0-9_.:+\/-]+\z/;
                my $priority = matrix_config_scalar($item_block, 'priority');
                $priority = 0 unless defined($priority) && $priority =~ /\A-?\d+\z/;
                my $alignment = lc(matrix_config_scalar($item_block, 'alignment') // 'left');
                $alignment = 'left' unless $alignment eq 'left' || $alignment eq 'right';
                push @items, {
                    name      => $name,
                    priority  => int($priority),
                    alignment => $alignment,
                };
            }
        }
        $saved{items} = \@items;
        $matrix_saved_statusbars{$bar} = \%saved;
        # A partial persisted config is not an exact runtime snapshot. Never
        # reconstruct a native bar from an invented empty item list.
        $found++ if defined $items_block;
    }

    # Older releases could persist its disabled native bars and
    # script-only prompt. After a restart or upgrade this is not a native
    # layout to restore: its callbacks disappear during UNLOAD.
    my $matrix_items = grep {
        grep { matrix_statusbar_item_is_owned($_->{name}) } @{$_->{items}}
    } values %matrix_saved_statusbars;
    my $empty_window = grep {
        my $saved = $matrix_saved_statusbars{$_};
        $saved && !@{$saved->{items}}
    } qw(window window_inact);
    my $matrix_bars = grep {
        $_->[0] =~ /\A(?:matrix_|network_channels_\d{2}\z)/i
    } matrix_config_direct_named_blocks($default);
    $matrix_saved_statusbars_from_matrix = $matrix_items
        || ($empty_window && $matrix_bars) ? 1 : 0;
    return $found;
}

sub matrix_snapshot_statusbar_names_from_text {
    my ($text) = @_;
    return 0 unless defined($text) && length($text);

    my $statusbar = matrix_find_named_config_block($text, 'statusbar');
    return 0 unless defined $statusbar;
    my $default = matrix_find_named_config_block($statusbar, 'default');
    return 0 unless defined $default;

    my $found = 0;
    for my $child (matrix_config_direct_named_blocks($default)) {
        my ($name) = @$child;
        next unless defined($name) && length($name);
        $matrix_runtime_statusbars_at_load{lc($name)} = $name;
        $found++;
    }
    return $found;
}

sub matrix_snapshot_key_bindings_from_config {
    my ($text) = @_;
    return unless defined($text) && length($text);
    my %wanted = map { $_ => 1 } (
        '^X',
        'mleft', 'mright', 'mup', 'mdown',
        # Recognize literal CSI bindings saved by earlier Matrix versions.
        'meta-[1;3D', 'meta-[1;3C', 'meta-[1;3A', 'meta-[1;3B',
        'meta-[M', 'meta-[<',
    );

    # Irssi's serialized keyboard list may contain literal braces in data.
    return unless $text =~ /^\s*keyboard\s*=\s*\(/mg;
    while ($text =~ /\G[\s,]*(?:\#[^\n]*\n[\s,]*)*\{/gc) {
        my $open = pos($text) - 1;
        my $block = matrix_extract_braced_block_at($text, $open);
        last unless defined $block;
        pos($text) = $open + length($block) + 2;
        my $key = matrix_config_scalar($block, 'key');
        my $id  = matrix_config_scalar($block, 'id');
        next unless defined($key) && $wanted{$key};
        next unless defined($id) && $id =~ /\A[A-Za-z0-9_.:+\/-]+\z/;
        my $data = matrix_config_scalar($block, 'data');
        $matrix_saved_key_bindings{$key} = {
            id   => $id,
            data => defined($data) ? $data : '',
        };
    }
}

sub matrix_snapshot_event_formats_runtime;
sub matrix_snapshot_event_formats_from_text;

# Saving to a different file updates Irssi's idea of the current config
# even when the file is deleted. Read native, unformatted event arguments
# instead. The capture is synchronous and restricted to these two commands.
my $matrix_ui_read;
sub matrix_capture_ui_info {
    my (undef, $module, undef, $format, @args) = @_;
    my $read = $matrix_ui_read or return;
    return unless defined $format && defined $module;
    return unless ($module eq 'fe-common/core' && $format =~ /\Abind_(?:header|list|footer)\z/)
        || ($module eq 'fe-text' && $format =~ /\Astatusbar_(?:info_\w+|list(?:_header|_footer)?|not_found)\z/);
    Irssi::signal_stop();
    my $key = $read->{key};
    if (defined $key) {
        if ($format eq 'bind_list' && @args >= 2 && $args[0] eq $key
                && $args[1] =~ m{\A[A-Za-z0-9_.:+/-]+\z}) {
            $read->{bindings}{$key} = {id=>$args[1],data=>$args[2] // ''};
        }
        $read->{queried}{$key} = 1 if $format eq 'bind_footer';
        return;
    }
    if ($format eq 'statusbar_list' && defined $args[0]) {
        $read->{names}{lc $args[0]} = $args[0];
        push @{$read->{geometry}}, [@args[1,2,4]] if $read->{geometry};
    }
    my $bar = $read->{bar};
    return unless defined $bar;
    my $target = $read->{bars}{$bar};
    if ($format eq 'statusbar_info_item_name' && @args >= 3
            && $args[0] =~ m{\A[A-Za-z0-9_.:+/-]+\z}
            && $args[1] =~ /\A-?\d+\z/ && $args[2] =~ /\A(?:left|right)\z/) {
        push @{$target->{items}}, {name=>$args[0], priority=>int($args[1]), alignment=>$args[2]};
    } elsif ($format =~ /\Astatusbar_info_(type|placement|position|visible)\z/) {
        $target->{$1} = $args[0];
    } elsif ($format eq 'statusbar_info_item_footer') {
        $target->{complete} = 1;
    }
}

sub matrix_read_runtime_ui {
    my $read = $matrix_ui_read = { names=>{}, bindings=>{}, queried=>{}, bars=>{} };
    Irssi::signal_add_first('print format', \&matrix_capture_ui_info);
    my $ok = eval {
        for my $key (qw(^X mleft mright mup mdown), 'meta-[M', 'meta-[<',
                'meta-[1;3A', 'meta-[1;3B', 'meta-[1;3C', 'meta-[1;3D') {
            $read->{key} = $key;
            Irssi::command('bind ' . $key);
        }
        delete $read->{key};
        Irssi::command('statusbar');
        for my $bar (qw(window window_inact prompt topic)) {
            next unless exists $read->{names}{$bar};
            $read->{bar} = $bar;
            $read->{bars}{$bar} = {items=>[], disabled=>'no'};
            Irssi::command('statusbar info ' . $bar);
        }
        1;
    };
    Irssi::signal_remove('print format', \&matrix_capture_ui_info);
    undef $matrix_ui_read;
    return unless $ok;
    for my $key (keys %{$read->{queried}}) {
        if (my $binding = $read->{bindings}{$key}) {
            $matrix_saved_key_bindings{$key} = $binding;
        } elsif ($key =~ /\A(?:\^X|mleft|mright|mup|mdown)\z/) {
            $matrix_saved_key_bindings{$key} = {deleted=>1};
        } else {
            delete $matrix_saved_key_bindings{$key};
        }
    }
    return unless keys %{$read->{names}};
    %matrix_runtime_statusbars_at_load = %{$read->{names}};
    for my $bar (qw(window window_inact prompt topic)) {
        my $live = $read->{bars}{$bar};
        if ($live && $live->{complete}) {
            $matrix_saved_statusbars{$bar} = $live;
        } elsif (!$live) {
            # Disabled bars are omitted from /statusbar info.
            $matrix_saved_statusbars{$bar} ||= {items=>[]};
            $matrix_saved_statusbars{$bar}{disabled} = 'yes';
        }
    }
}

sub matrix_snapshot_public_runtime_state {
    return if $matrix_public_state_snapshotted;
    $matrix_public_state_snapshotted = 1;

    my $config = matrix_read_persisted_config();
    if (length $config) {
        matrix_snapshot_key_bindings_from_config($config);
        matrix_snapshot_statusbars_from_text($config);
        matrix_snapshot_statusbar_names_from_text($config);
    }

    matrix_read_runtime_ui();

    # Capture current runtime formats, including unsaved /FORMAT changes,
    # before MATRIX applies overrides. If the theme API cannot supply all
    # formats, fall back to persisted overrides from the normal config.
    matrix_snapshot_event_formats_runtime();
    matrix_snapshot_event_formats_from_text($config)
        if !$matrix_saved_event_formats_complete && length($config);
}

sub matrix_irssi_quote_arg {
    my ($value) = @_;
    $value = '' unless defined $value;
    $value =~ s/\\/\\\\/g;
    $value =~ s/"/\\"/g;
    $value =~ s/[\x00-\x1f\x7f]//g;
    return '"' . $value . '"';
}

sub matrix_decode_valid_utf8 {
    my ($text) = @_;
    $text = '' unless defined $text;
    if (!utf8::is_utf8($text) && length($text)) {
        my $decoded = eval { decode('UTF-8', $text, FB_CROAK) };
        $text = $decoded if defined($decoded) && !$@;
    }
    return $text;
}

sub matrix_terminal_plain_text {
    my ($text) = @_;
    $text = matrix_decode_valid_utf8($text);
    $text =~ s/[\x00-\x1f\x7f-\x9f]//g;
    return $text;
}

# Irssi 1.2+ exposes its own wcwidth implementation to Perl. Use it when
# available so wide UTF-8 glyphs and combining characters do not shift padding
# or mouse hitboxes; retain a safe fallback for older supported builds.
sub matrix_text_width {
    my ($text) = @_;
    $text = '' unless defined $text;
    if (Irssi->can('string_width')) {
        my $width = eval { Irssi::string_width($text) };
        return int($width) if defined($width) && !$@ && $width =~ /\A\d+\z/;
    }
    return length($text);
}

sub matrix_text_truncate_cells {
    my ($text, $cells) = @_;
    $text = '' unless defined $text;
    $cells = int($cells // 0);
    return '' if $cells <= 0;
    return $text if matrix_text_width($text) <= $cells;

    my $bytes = !utf8::is_utf8($text);
    my $value = matrix_decode_valid_utf8($text);
    my ($chars, $octets) = eval { Irssi::string_chars_for_width($value, $cells) };
    my $n = defined($chars) && $chars =~ /\A\d+\z/ ? $chars : length($value);
    $n = length($value) if $n > length($value);
    while ($n && matrix_text_width(substr($value, 0, $n)) > $cells) { --$n }
    my $out = substr($value, 0, $n);
    utf8::encode($out) if $bytes && utf8::is_utf8($out);
    return $out;
}

sub matrix_saved_binding_is_our_navigation_command {
    my ($saved) = @_;
    return 0 unless $saved && defined($saved->{id}) && defined($saved->{data});
    return 0 unless lc($saved->{id}) eq 'command';
    my $data = uc($saved->{data});
    $data =~ s/^\s+|\s+$//g;
    return $data =~ /\A(?:MATRIXNETNEXT|MATRIXNAVLEFT|MATRIXNAVRIGHT|MATRIXNAVUP|MATRIXNAVDOWN)\z/
        ? 1 : 0;
}

sub matrix_restore_one_saved_binding {
    my ($key, $saved) = @_;

    return Irssi::command('^bind -delete ' . $key) if $saved && $saved->{deleted};
    # A stale binding left by an older MATRIX must not be restored after its
    # command handlers disappear. With no genuine snapshot, use Irssi's own
    # default for the normal navigation key.
    if (!$saved || matrix_saved_binding_is_our_navigation_command($saved)) {
        Irssi::command('^bind -reset ' . $key);
        return;
    }

    my $id = $saved->{id} // '';
    return Irssi::command('^bind -reset ' . $key)
        unless $id =~ /\A[A-Za-z0-9_.:+\/-]+\z/;

    my $command = '^bind -delete ' . $key;
    Irssi::command($command);
    $command = '^bind ' . $key . ' ' . $id;
    my $data = $saved->{data} // '';
    # /bind consumes the rest of the line verbatim, including quotes.
    $data =~ s/[\r\n\x00]//g;
    $command .= ' ' . $data if length $data;
    Irssi::command($command);
}

sub matrix_restore_saved_key_bindings {
    local $matrix_writing_bind = 1;
    for my $key (
        '^X',
        'mleft', 'mright', 'mup', 'mdown',
    ) {
        next if $matrix_user_bound{$key};
        matrix_restore_one_saved_binding($key, $matrix_saved_key_bindings{$key});
    }

    # Remove raw terminal bindings only when this exact MATRIX instance installed
    # them. If an external mouse binding caused takeover to be refused, leave
    # both external keys completely untouched.
    if ($matrix_mouse_raw_bindings_installed) {
        for my $key ('meta-[M', 'meta-[<') {
            next if $matrix_user_bound{$key};
            Irssi::command('^bind -delete ' . $key);
        }
        $matrix_mouse_raw_bindings_installed = 0;
    }
}

sub matrix_statusbar_item_is_owned {
    my ($name) = @_;
    return defined($name) && ($name =~ /\Amatrix_/i
        || $name eq 'pm_unread' || $name eq 'prv_status') ? 1 : 0;
}

sub matrix_saved_statusbar_is_usable {
    my ($bar, $saved) = @_;
    return 0 unless $saved && ref($saved->{items}) eq 'ARRAY';
    return 0 if grep { matrix_statusbar_item_is_owned($_->{name}) }
        @{$saved->{items}};
    # An empty bar (or one containing only borders/input) is residue from a
    # broken unload, not a usable native status/prompt. Restore its defaults.
    return scalar grep {
        my $name = $_->{name} // '';
        length($name) && $name !~ /\A(?:barstart|barend|topicbarstart|topicbarend)\z/
            && !($bar eq 'prompt' && $name eq 'input')
    } @{$saved->{items}};
}

sub matrix_restore_saved_statusbars {
    my @native = @_ ? @_ : qw(window window_inact prompt topic);
    if ($matrix_saved_statusbars_from_matrix) {
        # Script-owned saved layouts cannot be used after callbacks disappear.
        Irssi::command('^statusbar reset ' . $_) for @native;
        return;
    }

    # /STATUSBAR RESET alone discards custom pre-MATRIX positions and items.
    # Recreate exactly the captured native bars, while the unload guard keeps
    # setup-change callbacks from rebuilding MATRIX during restoration.
    for my $bar (@native) {
        my $saved = $matrix_saved_statusbars{$bar};
        unless (matrix_saved_statusbar_is_usable($bar, $saved)) {
            Irssi::command('^statusbar reset ' . $bar);
            Irssi::command('^statusbar modify -disable ' . $bar)
                if $saved && ($saved->{disabled} // '') =~ /\A(?:1|yes|true|on)\z/i;
            next;
        }
        Irssi::command('^statusbar reset ' . $bar);
        for my $item (qw(
            barstart barend time user window window_empty lag act more
            topicbarstart topicbarend topic topic_empty prompt prompt_empty input
            matrix_dark_fill matrix_sidebar_blank_row matrix_sidebar_blue_separator
            matrix_sidebar_topic matrix_prompt_context matrix_sidebar_clock
            matrix_sidebar_clock_pm matrix_sidebar_act_overflow pm_unread prv_status
        )) {
            Irssi::command('^statusbar removeitem ' . $item . ' ' . $bar);
        }
        for my $item (@{$saved->{items}}) {
            my $name = $item->{name} // '';
            next unless $name =~ /\A[A-Za-z0-9_.:+\/-]+\z/;
            # Saved /SAVE output may still contain residue from an older MATRIX.
            # Never re-add callbacks which vanish together with this script.
            next if matrix_statusbar_item_is_owned($name);
            my $alignment = $item->{alignment} eq 'right' ? 'right' : 'left';
            my $priority = int($item->{priority} // 0);
            # Irssi's -priority parser requires a quoted negative value.
            my $priority_arg = $priority < 0 ? '"' . $priority . '"' : $priority;
            Irssi::command(
                '^statusbar additem -alignment ' . $alignment
                . ' -priority ' . $priority_arg . ' ' . $name . ' ' . $bar
            );
        }
        my @flags;
        my $type = lc($saved->{type} // '');
        push @flags, '-type ' . $type if $type =~ /\A(?:root|window)\z/;
        my $placement = lc($saved->{placement} // '');
        push @flags, '-placement ' . $placement
            if $placement =~ /\A(?:top|bottom)\z/;
        my $position = $saved->{position} // '';
        push @flags, '-position ' . int($position)
            if $position =~ /\A-?\d+\z/;
        my $visible = lc($saved->{visible} // '');
        push @flags, '-visible ' . $visible
            if $visible =~ /\A(?:active|inactive|always)\z/;
        my $disabled = lc($saved->{disabled} // '');
        push @flags, $disabled =~ /\A(?:1|yes|true|on)\z/
            ? '-disable' : '-nodisable';
        Irssi::command('^statusbar modify ' . join(' ', @flags) . ' ' . $bar);
    }
}

# Old MATRIX/DUAL releases used several additional root/window bars. They are
# persistent Irssi configuration nodes rather than Perl-owned objects, so
# unloading a script does not remove them automatically. If one survives a
# reload, the shared matrix_sidebar_clock_pm item is drawn both there and in
# the native window bar: an incoming PM then exposes two Act rows. ADD
# -disable is deliberately used instead of MODIFY -disable because it is safe
# even when a clean profile has never seen that historical bar.
sub matrix_disable_legacy_statusbars {
    my ($force, $remove) = @_;
    return if $matrix_legacy_statusbars_cleaned && !$force;

    my %bars = map { lc($_) => $_ } qw(
        matrix_light_bar
        matrix_top_gap_bar
        matrix_clock_bar
        matrix_network_gap_bar
        clients_activity_bar
        matrix_network_stats_bar
        matrix_sidebar_act_gap_bar
        matrix_sidebar_info_bar
        matrix_sidebar_act_overflow_bar
        matrix_sidebar_input_gap_bar
        matrix_sidebar_chat_top_gap_bar
        matrix_sidebar_blue_separator_bar
        matrix_sidebar_chat_gap_bar
        matrix_sidebar_stats_bar
    );

    # Compact/Normal DUAL builds could leave up to 64 channel rows behind. Add
    # only the rows present in the runtime snapshot so a clean profile is not
    # filled with 64 unnecessary disabled configuration nodes. If the snapshot
    # could not be parsed, use the complete safe fallback range.
    my @legacy_channel_bars = map {
        $matrix_runtime_statusbars_at_load{$_}
    } grep {
        /^network_channels_\d{2}$/
    } keys %matrix_runtime_statusbars_at_load;
    if (@legacy_channel_bars) {
        $bars{lc($_)} = $_ for @legacy_channel_bars;
    }
    elsif (!keys %matrix_runtime_statusbars_at_load) {
        for my $slot (1 .. 64) {
            my $bar = sprintf('network_channels_%02d', $slot);
            $bars{lc($bar)} = $bar;
        }
    }

    for my $bar (values %bars) {
        if ($remove) {
            Irssi::command('^statusbar reset ' . $bar);
            next;
        }
        # ADD handles never-before-seen names, MODIFY also disables an already
        # existing bar (ADD alone is not an update on every Irssi version).
        Irssi::command('^statusbar add -disable ' . $bar);
        Irssi::command('^statusbar modify -disable ' . $bar);
    }
    $matrix_legacy_statusbars_cleaned = 1;
}

sub matrix_disable_owned_statusbars {
    my ($remove) = @_;
    # Force cleanup here: the current MATRIX release deliberately owns some of
    # the historical bar names while loaded. A normal guarded cleanup would
    # leave them enabled during UNLOAD after the first startup pass.
    matrix_disable_legacy_statusbars(1, $remove);
    for my $bar (qw(
        matrix_sidebar_topic_bar matrix_sidebar_topic_gap_bar
        matrix_sidebar_chat_top_gap_bar matrix_sidebar_blue_separator_bar
    )) {
        if ($remove) {
            Irssi::command('^statusbar reset ' . $bar);
            next;
        }
        Irssi::command('^statusbar add -disable ' . $bar);
        Irssi::command('^statusbar modify -disable ' . $bar);
    }
}

sub matrix_saved_binding_is_our_mouse_command {
    my ($key, $saved) = @_;
    return 0 unless $saved && defined($saved->{id}) && defined($saved->{data});
    return 0 unless lc($saved->{id}) eq 'command';
    my $data = uc($saved->{data});
    return 1 if $key eq 'meta-[M' && $data eq 'MATRIXMOUSEXTERM';
    return 1 if $key eq 'meta-[<' && $data eq 'MATRIXMOUSESGR';
    return 0;
}

sub matrix_saved_external_mouse_binding_present {
    for my $key ('meta-[M', 'meta-[<') {
        my $saved = $matrix_saved_key_bindings{$key};
        next unless $saved;
        return 1 unless matrix_saved_binding_is_our_mouse_command($key, $saved);
    }
    return 0;
}

# IMPORTANT: everything intentionally remains in package main. Irssi 1.4.x
# associates settings, signals, timers and statusbar items with the package of
# the loaded script. Splitting one file into Perl packages causes script=NULL
# assertions and CODE(...) callback failures.

my $matrix_dark_tick_tag;
my $matrix_layout_settle_tag;
my @matrix_startup_settle_tags;
my $matrix_timestamp_format_saved = 0;
my $matrix_previous_timestamp_format = undef;
my $matrix_previous_hilight_nick_matches_everywhere = 0;
my $matrix_hilight_nick_matches_everywhere_saved = 0;

# Force ordinary Irssi lines to use a timestamp with seconds. Brackets are
# supplied by the MATRIX timestamp abstract so they can stay dark gray while
# the time itself remains bright white.
# Track whether MATRIX applied its seconds-based timestamp format.
# Irssi 1.4.5 retains a Perl array for every signal_emit call. A native
# /SET dispatches the same setup notification and refreshes the clock cache.
# Reassert only a known boolean: never interpolate a user's format into a command.
sub matrix_notify_setup_changed {
    my $value = Irssi::settings_get_bool('hilight_nick_matches_everywhere') ? 'ON' : 'OFF';
    Irssi::command('^set hilight_nick_matches_everywhere ' . $value);
}

sub matrix_apply_message_timestamp_format {
    if (!$matrix_timestamp_format_saved) {
        $matrix_previous_timestamp_format =
            Irssi::settings_get_str('timestamp_format');
        $matrix_timestamp_format_saved = 1;
    }
    my $changed = 0;
    if (Irssi::settings_get_str('timestamp_format') ne '%H:%M:%S') {
        Irssi::settings_set_str('timestamp_format', '%H:%M:%S');
        $changed = 1;
    }

    # Irssi normally recognises an own-nick highlight only at the beginning of
    # a public line. MATRIX treats the same standalone nick anywhere in the
    # sentence identically, e.g. both "mxl: hi" and "hi, mxl are you there?".
    if (!$matrix_hilight_nick_matches_everywhere_saved) {
        $matrix_previous_hilight_nick_matches_everywhere =
            Irssi::settings_get_bool('hilight_nick_matches_everywhere') ? 1 : 0;
        $matrix_hilight_nick_matches_everywhere_saved = 1;
    }
    if (!Irssi::settings_get_bool('hilight_nick_matches_everywhere')) {
        Irssi::settings_set_bool('hilight_nick_matches_everywhere', 1);
        $changed = 1;
    }

    # Irssi caches the rendered timestamp format. Avoid dispatching setup
    # changed (and restarting unrelated timers) if nothing changed.
    matrix_notify_setup_changed() if $changed;
}

sub matrix_restore_message_timestamp_format {
    return unless $matrix_timestamp_format_saved;
    # Restore the user's original value, not a hard-coded MATRIX default.
    Irssi::settings_set_str(
        'timestamp_format',
        defined($matrix_previous_timestamp_format)
            ? $matrix_previous_timestamp_format : '%H:%M',
    );
    $matrix_previous_timestamp_format = undef;
    $matrix_timestamp_format_saved = 0;
    if ($matrix_hilight_nick_matches_everywhere_saved) {
        Irssi::settings_set_bool(
            'hilight_nick_matches_everywhere',
            $matrix_previous_hilight_nick_matches_everywhere ? 1 : 0,
        );
        $matrix_hilight_nick_matches_everywhere_saved = 0;
    }
    matrix_notify_setup_changed();
}

# -----------------------------------------------------------------------------
# Monochrome IRC event formats
# -----------------------------------------------------------------------------
# These are regular Irssi /FORMAT overrides rather than duplicate print hooks.
# Core IRC state handling, ignores, window levels and the network-bar callbacks
# therefore keep working normally.  The overrides are reset when the script is
# unloaded.
# Public-message nickname alignment. RIGHT preserves the MATRIX compact 9-cell
# column; LEFT uses the natural Irssi layout without padding. /nickalign toggles
# between them without touching the user's saved theme.

my %matrix_left_nick_formats = (
    own_msg =>
        '{ownmsgnick $2 {ownnick $0}}$1',
    own_msg_channel =>
        '{ownmsgnick $3 {ownnick $0}{msgchannel $1}}$2',
    pubmsg_me =>
        '{pubmsgmenick $2 {menick $0}}$1',
    pubmsg_me_channel =>
        '{pubmsgmenick $3 {menick $0}{msgchannel $1}}$2',
    pubmsg_hilight =>
        '{pubmsghinick $0 $3 $1}$2',
    pubmsg_hilight_channel =>
        '{pubmsghinick $0 $4 $1{msgchannel $2}}$3',
    pubmsg =>
        '{pubmsgnick $2 {pubnick $0}}$1',
    pubmsg_channel =>
        '{pubmsgnick $3 {pubnick $0}{msgchannel $1}}$2',
);

sub matrix_nick_alignment_mode {
    my $mode = lc(Irssi::settings_get_str('matrix_nick_alignment') // 'right');
    return $mode eq 'left' ? 'left' : 'right';
}

sub matrix_event_format_value {
    my ($module, $key, $right_value) = @_;
    if ($matrix_style ne 'classic' && $key =~ /\A(?:join(?:_extended(?:_account)?)?|part|nick_changed|your_nick_changed)\z/) {
        my @trail = matrix_trail();
        @trail = reverse @trail if $key eq 'part';
        my @chars = split //, $key eq 'part' ? '<<<' : $key =~ /nick/ ? '~~>' : '>>>';
        my $sign = join '', map { $trail[$_] . $chars[$_] } 0 .. 2;
        $right_value =~ s/^\S+/$sign/;
    }
    return $right_value unless matrix_nick_alignment_mode() eq 'left';
    return $right_value unless lc($module // '') eq 'core';
    return exists($matrix_left_nick_formats{$key})
        ? $matrix_left_nick_formats{$key}
        : $right_value;
}

# Three foreground steps. On 16-colour terminals finish with the same
# white tip as the Matrix animation rather than mapping two greens to one.
my @matrix_event_green = ($ENV{TERM} // '') =~ /(?:256|direct|truecolor)/i
    ? ('%X1c', '%X1o', '%X4x')  # palette 28, 40, 157
    : ('%g', '%G', '%W');
my $matrix_join_sign = join '', map { $_ . '>' } @matrix_event_green;
my $matrix_part_sign = join '', map { $_ . '<' } reverse @matrix_event_green;
my $matrix_nick_sign = $matrix_event_green[0] . '~' . $matrix_event_green[1]
    . '~' . $matrix_event_green[2] . '>';

my @matrix_event_formats = (
    # IMPORTANT: /FORMAT expects the public module names "core" and "irc".
    # Paths such as fe-common/core are source-tree paths and are not accepted
    # by the Irssi /FORMAT command.

    # Keep only the brackets dark gray and render the time bright white.
    # The leading blank cell preserves the existing public/PM line indent.
    ['core', 'timestamp',
        ' %K[%W$Z%K]%n'],

    # Public-channel conversation nicks are right-aligned inside a compact
    # nine-cell column. The ! modifier keeps nicknames longer than nine cells
    # intact instead of truncating them. Channel modes (@/+/...) remain on the
    # left side of the padded nickname, for example: <+      matrix>.
    ['core', 'own_msg',
        '{ownmsgnick $2 {ownnick $[!-9]0}}$1'],
    ['core', 'own_msg_channel',
        '{ownmsgnick $3 {ownnick $[!-9]0}{msgchannel $1}}$2'],
    ['core', 'pubmsg_me',
        '{pubmsgmenick $2 {menick $[!-9]0}}$1'],
    ['core', 'pubmsg_me_channel',
        '{pubmsgmenick $3 {menick $[!-9]0}{msgchannel $1}}$2'],
    ['core', 'pubmsg_hilight',
        '{pubmsghinick $0 $3 $[!-9]1}$2'],
    ['core', 'pubmsg_hilight_channel',
        '{pubmsghinick $0 $4 $[!-9]1{msgchannel $2}}$3'],
    ['core', 'pubmsg',
        '{pubmsgnick $2 {pubnick $[!-9]0}}$1'],
    ['core', 'pubmsg_channel',
        '{pubmsgnick $3 {pubnick $[!-9]0}{msgchannel $1}}$2'],

    # JOIN: a green trail with its bright tip pointing right.
    ['core', 'join',
        $matrix_join_sign . ' %W$0 %K[%w$1%K] %whas joined %W$2%N'],
    ['core', 'join_extended',
        $matrix_join_sign . ' %W$0 %K[%w$1%K] %whas joined %W$2%N'],
    ['core', 'join_extended_account',
        $matrix_join_sign . ' %W$0 %K[%w$1%K] %whas joined %W$2%N'],

    # PART: the JOIN gradient in reverse.
    ['core', 'part',
        $matrix_part_sign . ' %w$0 %K[%K$1%K] %whas left %W$2 %K[$3]%N'],

    # QUIT keeps only the <<< marker red. Nick and ident@host use the same
    # normal-gray colour; KICK also keeps only its <<< marker red.
    # The ordinary quit format has no channel argument. quit_once includes
    # the channel in $3 when Irssi prints one quit only once for that window.
    ['core', 'quit',
        '%R<<< %w$0 %K[%w$1%K] %whas quit %K[$2]%N'],
    ['core', 'quit_once',
        '%R<<< %w$0 %K[%w$1%K] %whas quit %W$3 %K[$2]%N'],
    ['core', 'kick',
        '%R<<<%W $0 %wwas kicked from %W$1 %wby %W$2 %K[$3]%N'],

    # Nick changes.
    ['core', 'nick_changed',
        $matrix_nick_sign . ' %W$0 %K-> %W$1%N'],
    ['core', 'your_nick_changed',
        $matrix_nick_sign . ' %wYou are now known as %W$1%N'],

    # Topic and other informational events use one > so they do not
    # visually merge with the three-arrow JOIN marker.
    ['core', 'new_topic',
        '%K>%w   topic on %W$1 %wset by %W$0%K: %w$2%N'],
    ['core', 'topic_unset',
        '%K>%w   topic on %W$1 %wunset by %W$0%N'],
    ['core', 'endofnames',
        '%K>%w   %W$0%K: %w$1 nicks %K[$2 ops, $3 halfops, $4 voices, $5 normal]%N'],

    # Topic, MODE and sync information belongs to the public "irc" module.
    # Each uses one > followed by three spaces; JOIN/PART/QUIT/KICK stay unchanged.
    ['irc', 'topic',
        '%K>%w   Topic for %W$0%K: %w$1%N'],
    ['irc', 'topic_info',
        '%K>%w   Topic set by %W$0 %K[$2] [$1]%N'],
    ['irc', 'no_topic',
        '%K>%w   No topic set for %W$0%N'],
    ['irc', 'channel_synced',
        '%K>%w   %W$0 %wsynced in %K$1 %wseconds%N'],
    ['irc', 'chanmode_change',
        '%K>%w   mode/%W$0 %K[$1] %wby %W$2%N'],
    ['irc', 'server_chanmode_change',
        '%K>%w   server mode/%W$0 %K[$1] %wby %W$2%N'],
    ['irc', 'channel_mode',
        '%K>%w   mode/%W$0 %K[$1]%N'],
);


sub matrix_event_format_aliases {
    my ($module) = @_;
    return ($module, 'fe-common/' . $module);
}

sub matrix_snapshot_event_formats_from_text {
    my ($text) = @_;
    return 0 unless defined($text) && length($text);

    my $formats = matrix_find_named_config_block($text, 'formats');
    return 0 unless defined $formats;

    my $found = 0;
    for my $entry (@matrix_event_formats) {
        my ($module, $key) = @$entry;
        my $value;
        for my $alias (matrix_event_format_aliases($module)) {
            my $module_block = matrix_find_named_config_block($formats, $alias);
            next unless defined $module_block;
            $value = matrix_config_scalar($module_block, $key);
            last if defined $value;
        }
        next unless defined $value;
        # Never feed control characters/newlines from a file back into the Irssi
        # command parser. Ordinary theme format control uses printable % codes.
        next if $value =~ /[\x00-\x1f\x7f]/;
        my $saved_key = lc($module) . "\0" . $key;
        # Runtime theme state has priority because it can contain unsaved
        # /FORMAT changes. Persisted config is only a fallback for missing keys.
        $matrix_saved_event_formats{$saved_key} = $value
            unless exists $matrix_saved_event_formats{$saved_key};
        $found++;
    }

    $matrix_saved_event_formats_complete = !grep {
        my ($module, $key) = @$_;
        !exists $matrix_saved_event_formats{lc($module) . "\0" . $key};
    } @matrix_event_formats;
    return $found;
}

sub matrix_snapshot_event_formats_runtime {
    # Read the active theme directly. /SAVE -formats also writes every cached
    # theme, resurrecting private sidebar files from earlier script loads.
    my $theme = eval { Irssi::current_theme() };
    return 0 unless $theme;

    my $found = 0;
    for my $entry (@matrix_event_formats) {
        my ($module, $key) = @$entry;
        my $value;
        for my $alias (matrix_event_format_aliases($module)) {
            $value = eval { $theme->get_format($alias, $key) };
            last if defined($value) && !$@;
        }
        next unless defined($value) && $value !~ /[\x00-\x1f\x7f]/;
        $matrix_saved_event_formats{lc($module) . "\0" . $key} = $value;
        $found++;
    }
    $matrix_saved_event_formats_complete = 1
        if $found == scalar(@matrix_event_formats);
    return $found;
}

# Capture bindings, event formats and the four native bars before any embedded
# module can remove an older PM item or otherwise alter the user's layout.
matrix_snapshot_public_runtime_state();

# Irssi clears a whole dirty bar with its theme's base colour first. Give
# only our black rows explicit defaults so a wide redraw never starts blue.
# Register once, after the runtime snapshot and before installing overlays.
sub matrix_register_footer_backgrounds {
    return unless defined &Irssi::abstracts_register;
    my @names = qw(sb_matrix_clock_bar_bg sb_matrix_sidebar_chat_gap_bar_bg
                   sb_matrix_sidebar_chat_top_gap_bar_bg sb_matrix_sidebar_topic_gap_bar_bg
                   sb_matrix_sidebar_topic_bar_bg sb_matrix_sidebar_blue_separator_bar_bg);
    my $theme = eval { Irssi::current_theme() } or return;
    my @defaults;
    for my $name (@names) {
        my $existing = eval { $theme->format_expand('{' . $name . '}') };
        return if $@;
        push @defaults, $name, '%0%w' unless length($existing // '');
    }
    return unless @defaults;
    Irssi::abstracts_register(\@defaults);
}
matrix_register_footer_backgrounds();

# Irssi draws the one-cell gap between splits from the global window_border
# abstract. Reuse the private sidebar theme for the stock "default" theme.
# Supply it just during setup dispatch, keeping the real name in /SAVE and
# autosave. Other themes retain their own styling and window borders.
my $matrix_borrowed_theme;
my $matrix_dark_active = 0;
my $matrix_dark_paused = 0;
sub matrix_dark_before_setup {
    return if $matrix_unloading || $matrix_dark_paused || defined $matrix_borrowed_theme;
    my $name = Irssi::settings_get_str('theme') // '';
    $matrix_dark_active = 0;
    return unless $name =~ /\Adefault(?:\.theme)?\z/;
    return unless netbar_sidebar_prepare_black_theme();
    $matrix_borrowed_theme = $name;
    Irssi::settings_set_str('theme', $netbar_sidebar_theme_name);
    $matrix_dark_active = 1;
}

sub matrix_dark_after_setup {
    return unless defined $matrix_borrowed_theme;
    my $original = $matrix_borrowed_theme;
    undef $matrix_borrowed_theme;
    Irssi::settings_set_str('theme', $original)
        if Irssi::settings_get_str('theme') eq $netbar_sidebar_theme_name;
}

Irssi::signal_add_first('setup changed', 'matrix_dark_before_setup');
Irssi::signal_add_last('setup changed', 'matrix_dark_after_setup');
matrix_notify_setup_changed() if Irssi::settings_get_str('theme') =~ /\Adefault(?:\.theme)?\z/;
matrix_dark_after_setup();

my $matrix_event_formats_reapply_tag;

sub matrix_live_format {
    my ($module, $key) = @_;
    my $theme = eval { Irssi::current_theme() } or return undef;
    for my $alias (matrix_event_format_aliases($module)) {
        my $value = eval { $theme->get_format($alias, $key) };
        return $value if defined $value;
    }
    return undef;
}
sub matrix_apply_event_formats {
    my ($resume) = @_;
    for my $entry (@matrix_event_formats) {
        my ($module, $key, $right_value) = @$entry;
        my $id = lc($module) . "\0" . $key;
        # Only check live edits during a style, alignment or profile change.
        # Immediately after SAVE the native formats are intentionally live.
        if ($resume && $resume eq 'refresh' && exists $matrix_format_overlay{$id}) {
            my $live = matrix_live_format($module, $key);
            if (defined $live && $live ne $matrix_format_overlay{$id}) {
                $matrix_saved_event_formats{$id} = $live;
                $matrix_format_custom{$id} = 1;
            }
        }
        next if $resume && $matrix_format_custom{$id};
        delete $matrix_format_custom{$id};
        my $value = matrix_event_format_value($module, $key, $right_value);
        Irssi::command('^format ' . $module . ' ' . $key . ' ' . $value);
        $matrix_format_overlay{$id} = matrix_live_format($module, $key) // $value;
    }
}

sub matrix_restore_event_formats {
    Irssi::timeout_remove($matrix_event_formats_reapply_tag)
        if defined $matrix_event_formats_reapply_tag;
    undef $matrix_event_formats_reapply_tag;

    for my $entry (@matrix_event_formats) {
        my ($module, $key) = @$entry;
        my $saved_key = lc($module) . "\0" . $key;
        my $live = matrix_live_format($module, $key);
        if (defined($live) && exists($matrix_format_overlay{$saved_key})
                && $live ne $matrix_format_overlay{$saved_key}) {
            $matrix_format_custom{$saved_key} = 1;
            $matrix_saved_event_formats{$saved_key} = $live;
            next;
        }
        if (exists $matrix_saved_event_formats{$saved_key}) {
            my $value = $matrix_saved_event_formats{$saved_key};
            if (defined($value) && $value !~ /[\x00-\x1f\x7f]/) {
                Irssi::command('^format ' . $module . ' ' . $key . ' ' . $value);
                next;
            }
        }
        Irssi::command('^format -reset ' . $module . ' ' . $key);
    }

    # /FORMAT edits made while the private theme was active belong to the
    # user's default theme too. Transfer only user edits, never our overlay.
    return unless $matrix_dark_active && keys %matrix_format_custom
        && Irssi::settings_get_str('theme') =~ /\Adefault(?:\.theme)?\z/;
    $matrix_dark_paused = 1;
    matrix_notify_setup_changed();
    for my $entry (@matrix_event_formats) {
        my ($module, $key) = @$entry;
        my $id = lc($module) . "\0" . $key;
        next unless $matrix_format_custom{$id};
        my $value = $matrix_saved_event_formats{$id};
        next unless defined $value && $value !~ /[\x00-\x1f\x7f]/;
        Irssi::command('^format ' . $module . ' ' . $key . ' ' . $value);
    }
    $matrix_dark_paused = 0;
    matrix_notify_setup_changed() unless $matrix_unloading;
}

sub matrix_run_event_formats_reapply {
    matrix_load_style();
    undef $matrix_event_formats_reapply_tag;
    matrix_overlay_invalidate();
    return if $matrix_unloading;
    # A theme/config reread replaces formats AND persisted statusbar geometry.
    # Reconstruct them in one frozen frame so there is no intermediate prompt
    # without its Act/topic companions. Do not force a WINDOW split rebuild.
    matrix_with_frozen_refresh(sub {
        if (!$matrix_dark_active && Irssi::settings_get_str('theme') =~ /\Adefault(?:\.theme)?\z/) {
            matrix_notify_setup_changed();
        }
        matrix_apply_message_timestamp_format();
        matrix_apply_event_formats();
        netbar_install_navigation_bindings()
            if defined &netbar_install_navigation_bindings;
        if (defined(&netbar_sidebar_reapply_chrome)
            && defined(&netbar_sidebar_window)
            && netbar_sidebar_window()
            && Irssi::settings_get_bool('network_statusbars_enabled')) {
            netbar_sidebar_reapply_chrome();
        }
        else {
            matrix_apply_dynamic_prompt() if defined &matrix_apply_dynamic_prompt;
            netbar_schedule_refresh() if defined &netbar_schedule_refresh;
        }
    });
    matrix_overlay_sync();
}

sub matrix_command_formats {
    # Reapply only the clock here. Do not alter highlight preferences.
    if (Irssi::settings_get_str('timestamp_format') ne '%H:%M:%S') {
        Irssi::settings_set_str('timestamp_format', '%H:%M:%S');
        matrix_notify_setup_changed();
    }
    matrix_apply_event_formats();
    matrix_apply_dynamic_prompt() if defined &matrix_apply_dynamic_prompt;
    my $mode = matrix_nick_alignment_mode() eq 'left'
        ? 'LEFT (native Irssi)'
        : 'RIGHT (9-character field)';
    Irssi::print('MATRIX: applied timestamp, nickname alignment ' . $mode . ', dynamic PROMPT and JOIN/PART/QUIT/KICK/NICK/TOPIC/MODE/SYNC formats.', Irssi::MSGLEVEL_CLIENTCRAP());
}

sub matrix_command_nickalign {
    my ($data, $server, $witem) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;
    my $arg = lc($data);

    if ($arg eq 'status') {
        my $mode = matrix_nick_alignment_mode();
        Irssi::print(
            $mode eq 'left'
                ? 'MATRIX nickalign: LEFT - native Irssi alignment, without padding.'
                : 'MATRIX nickalign: RIGHT - nicknames right-aligned in a 9-character field.'
        );
        return;
    }

    my $mode;
    if ($arg eq '' || $arg eq 'toggle') {
        $mode = matrix_nick_alignment_mode() eq 'right' ? 'left' : 'right';
    }
    elsif ($arg eq 'left' || $arg eq 'default') {
        $mode = 'left';
    }
    elsif ($arg eq 'right') {
        $mode = 'right';
    }
    else {
        Irssi::print('Usage: /nickalign [left|right|default|status]  (no argument = toggle)');
        return;
    }

    matrix_setting_str('matrix_nick_alignment', $mode);
    matrix_apply_event_formats('refresh');
    matrix_nick_colours_refresh();
    Irssi::command('^redraw');
    return if $matrix_menu_applying;
    Irssi::print(
        $mode eq 'left'
            ? 'MATRIX nickalign: LEFT - native Irssi alignment, without padding.'
            : 'MATRIX nickalign: RIGHT - nicknames right-aligned in a 9-character field.'
    );
}

Irssi::command_bind('matrixformats', 'matrix_command_formats');
Irssi::command_bind('nickalign', 'matrix_command_nickalign');

sub matrix_schedule_event_formats_reapply {
    return if $matrix_unloading;
    Irssi::timeout_remove($matrix_event_formats_reapply_tag)
        if defined $matrix_event_formats_reapply_tag;
    $matrix_event_formats_reapply_tag = Irssi::timeout_add_once(
        250,
        'matrix_run_event_formats_reapply',
        0,
    );
}

# /RELOAD or a theme reload may replace custom /FORMAT values. Reapply them
# once the new configuration/theme is fully installed.
Irssi::signal_add_last('setup reread', 'matrix_schedule_event_formats_reapply');
Irssi::signal_add_last('theme created', 'matrix_schedule_event_formats_reapply');


# Minimal shell-style prompt. The adjacent built-in input item keeps Irssi's
# normal editing behavior and the stable MATRIX cursor.
sub matrix_prompt_context {
    my ($item, $get_size_only) = @_;
    return unless $item;
    # Irssi uses $$ for a literal dollar; a single $ starts an expando.
    $item->default_handler($get_size_only, $matrix_privacy ? '%0    ' : '%0%W ~$$%0%W ', '', 1);
}

# Keep every related Irssi repaint inside one terminal frame. This is the same
# refresh discipline used by the stable DUAL Compact/Normal layouts: curses
# remains the sole owner of the physical cursor while multiple statusbar and
# sidebar changes are committed together.
my $matrix_refresh_freeze_depth = 0;

# Irssi can buffer the tail of a terminal control sequence across a
# callback. A nested freeze/thaw does not flush the outer native frame.
# Yield to the event loop before direct tty output after a text print.
# The writable watch is one-shot. It is installed only on demand, never
# once per message. Queue work by kind, not stale coordinates or bytes.
my ($matrix_text_pending, $matrix_paint_watch, $matrix_paint_retry);
my %matrix_paint_waiting;

sub matrix_cancel_paint {
    my ($kind) = @_;
    if (defined $kind) {
        delete $matrix_paint_waiting{$kind};
        return if %matrix_paint_waiting;
    } else {
        %matrix_paint_waiting = ();
    }
    # A cancelled watch has not crossed the native frame boundary yet.
    $matrix_text_pending = 1 if defined($matrix_paint_watch) || defined($matrix_paint_retry);
    Irssi::input_remove($matrix_paint_watch) if defined $matrix_paint_watch;
    Irssi::timeout_remove($matrix_paint_retry) if defined $matrix_paint_retry;
    undef $matrix_paint_watch;
    undef $matrix_paint_retry;
}

sub matrix_arm_paint {
    my ($backoff) = @_;
    $matrix_text_pending = 0;
    if (!$backoff && -t STDERR) {
        $matrix_paint_watch = Irssi::input_add(fileno(STDERR), Irssi::INPUT_WRITE(),
            'matrix_paint_ready', 0);
        return if $matrix_paint_watch;
        undef $matrix_paint_watch;
    }
    # Don't spin on a continuously writable tty during a message flood.
    $matrix_paint_retry = Irssi::timeout_add_once(10, 'matrix_paint_ready', 0);
}

sub matrix_defer_paint {
    my ($kind,$always) = @_;
    my $armed = defined($matrix_paint_watch) || defined($matrix_paint_retry);
    return 0 if $matrix_unloading || (!$always && !$matrix_refresh_freeze_depth
        && !$matrix_text_pending && !$armed);
    $matrix_paint_waiting{$kind} = 1;
    matrix_arm_paint(0) unless $armed;
    return 1;
}

sub matrix_paint_ready {
    my $was_watch = defined $matrix_paint_watch;
    Irssi::input_remove($matrix_paint_watch) if $was_watch;
    undef $matrix_paint_watch;
    undef $matrix_paint_retry;
    return if $matrix_unloading || !%matrix_paint_waiting;
    # Yield once more for overlapping traffic, then make progress even
    # during a sustained flood. The common writer commits the native frame
    # before the actual output. Never wait for the channel to go quiet.
    if ($matrix_text_pending && $was_watch) {
        # Cursor visibility carries no coordinates. Commit it before the
        # backoff, while leaving any pending animation on the normal queue.
        if ($matrix_privacy && delete $matrix_paint_waiting{cursor}) {
            netbar_matrix_input_cursor_commit();
            return unless %matrix_paint_waiting;
        }
        # The writable boundary can restore the Screen margin now. More
        # messages in the same dispatch must not push this behind another
        # timer. The writer flushes the native frame before emitting rows.
        if (delete $matrix_paint_waiting{nicks}) {
            $matrix_text_pending = 0;
            nicklist_redraw();
            return unless %matrix_paint_waiting;
        }
        return matrix_arm_paint(1);
    }
    $matrix_text_pending = 0;
    my %draw = %matrix_paint_waiting;
    %matrix_paint_waiting = ();
    netbar_mouse_tracking_commit() if $draw{mouse};
    matrix_copy_commit() if $draw{copy};
    netbar_matrix_input_commit() if $draw{glyph};
    netbar_matrix_input_cursor_commit() if $draw{cursor};
    nicklist_redraw() if $draw{nicks};
    matrix_number_tick() if $draw{numbers};
    if ($draw{authors}) {
        local $@;
        eval { matrix_author_paint() };
    }
    matrix_overlay_tick() if $draw{effect};
    netbar_matrix_resume_frame() if $draw{transition};
}

sub matrix_with_frozen_refresh {
    my ($callback) = @_;
    return 0 unless ref($callback) eq 'CODE';

    my $outer = $matrix_refresh_freeze_depth++;
    Irssi::term_refresh_freeze() unless $outer;

    my $ok = eval {
        $callback->();
        1;
    };
    my $error = $@;

    $matrix_refresh_freeze_depth--;
    Irssi::term_refresh_thaw() unless $outer;
    # A native sidebar commit can show its entry cursor even without a key.
    matrix_defer_paint('cursor',1) if !$outer && $matrix_privacy && !$matrix_unloading;
    die $error unless $ok;
    return 1;
}

sub matrix_schedule_cursor_reassert {
    return if $matrix_unloading;
    netbar_matrix_input_cursor_schedule_apply(90)
        if defined &netbar_matrix_input_cursor_schedule_apply;
}

my $matrix_bottom_rows_redraw_tag;
my $matrix_bottom_rows_prompt_pending = 0;

sub matrix_redraw_bottom_rows_now {
    my ($include_prompt) = @_;
    return if $matrix_unloading;
    matrix_with_frozen_refresh(sub {
        Irssi::statusbar_items_redraw('matrix_sidebar_clock');
        Irssi::statusbar_items_redraw('matrix_sidebar_blue_separator');
        Irssi::statusbar_items_redraw('matrix_prompt_context')
            if $include_prompt;
    });

}

sub matrix_run_bottom_rows_redraw {
    if ($matrix_unloading) {
        $matrix_bottom_rows_redraw_tag = undef;
        $matrix_bottom_rows_prompt_pending = 0;
        return;
    }
    my $include_prompt = $matrix_bottom_rows_prompt_pending ? 1 : 0;
    $matrix_bottom_rows_redraw_tag = undef;
    $matrix_bottom_rows_prompt_pending = 0;
    matrix_redraw_bottom_rows_now($include_prompt);
}

sub matrix_schedule_bottom_rows_redraw {
    my ($include_prompt) = @_;
    return if $matrix_unloading;
    $matrix_bottom_rows_prompt_pending = 1 if $include_prompt;
    return if defined $matrix_bottom_rows_redraw_tag;
    $matrix_bottom_rows_redraw_tag = Irssi::timeout_add_once(
        20,
        'matrix_run_bottom_rows_redraw',
        0,
    );
}

my $matrix_prompt_context_signature = '';

sub matrix_active_prompt_signature {
    my $window = Irssi::active_win();
    return '' unless $window;

    my $active = $window->{active};
    my $server = $active && $active->{server}
        ? $active->{server}
        : $window->{active_server};
    return join("\x1f",
        int($window->{refnum} // 0),
        $active ? ($active->{type} // ref($active) // '') : '',
        $active ? ($active->{name} // '') : '',
        $server ? ($server->{tag} // $server->{chatnet} // '') : '',
    );
}

sub matrix_redraw_prompt_context {
    return if $matrix_unloading;
    # One focus change may emit several related Irssi signals. Paint only the
    # footer, prompt and topic when their real context changed.
    my $signature = matrix_active_prompt_signature();
    return if $signature eq $matrix_prompt_context_signature;
    $matrix_prompt_context_signature = $signature;

    my $bottom_rows_pending = defined($matrix_bottom_rows_redraw_tag) ? 1 : 0;
    if ($bottom_rows_pending) {
        Irssi::timeout_remove($matrix_bottom_rows_redraw_tag);
        undef $matrix_bottom_rows_redraw_tag;
        $matrix_bottom_rows_prompt_pending = 0;
    }

    matrix_with_frozen_refresh(sub {
        Irssi::statusbar_items_redraw('matrix_prompt_context');
        Irssi::statusbar_items_redraw('matrix_sidebar_topic');
        Irssi::statusbar_items_redraw('matrix_sidebar_blue_separator');

    });
    matrix_schedule_cursor_reassert();
}

sub matrix_apply_dynamic_prompt {
    return if $matrix_unloading;
    return unless Irssi::settings_get_bool('network_statusbars_enabled');
    matrix_with_frozen_refresh(sub {
    Irssi::command(
        '^statusbar modify -nodisable -type window -placement bottom '
        . '-position 100 -visible active prompt'
    );

    # Rebuild the prompt bar in one deterministic order. The special input item
    # can expand to the full terminal width; if a later config/theme reread moves
    # it before our label, that label appears at the far right. Removing and
    # re-adding all prompt-row items guarantees the same terminal prompt on
    # channels, QUERYs and Status: matrix_prompt_context, input.
    for my $item (qw(prompt prompt_empty matrix_prompt_context input)) {
        Irssi::command('^statusbar removeitem ' . $item . ' prompt');
    }

    Irssi::command(
        '^statusbar additem -alignment left -priority 1000 '
        . 'matrix_prompt_context prompt'
    );
    Irssi::command(
        '^statusbar additem -alignment left -after matrix_prompt_context '
        . '-priority 10 input prompt'
    );

    Irssi::statusbar_items_redraw('matrix_prompt_context');
    matrix_schedule_cursor_reassert();
    });
}

Irssi::statusbar_item_register(
    'matrix_prompt_context',
    0,
    'matrix_prompt_context'
);

for my $signal (
    'window changed',
    'window changed automatic',
    'window item changed',
    'window item server changed',
    'server connected',
    'server disconnected',
) {
    Irssi::signal_add_last($signal, 'matrix_redraw_prompt_context');
}

# Flexible black filler. It expands into every otherwise unused statusbar cell,
# preventing the active theme's default background from showing through.
sub matrix_dark_fill {
    my ($item, $get_size_only) = @_;
    return unless $item;

    if ($get_size_only) {
        $item->{min_size} = 0;
        $item->{max_size} = 4096;
        return;
    }

    my $width = defined($item->{size}) ? int($item->{size}) : 0;
    return if $width <= 0;

    $item->default_handler(0, '%0%W' . (' ' x $width), '', 1);
}

# A statusbar containing only matrix_dark_fill can be assigned width zero,
# because that generic filler intentionally has min_size=0. This dedicated
# item reserves at least one cell, forcing Irssi to keep a real one-line black
# separator between the scrolling chat area and the clock/Act rows.
sub matrix_sidebar_blank_row {
    my ($item, $get_size_only) = @_;
    return unless $item;

    if ($get_size_only) {
        $item->{min_size} = 1;
        $item->{max_size} = 4096;
        return;
    }

    my $width = defined($item->{size}) ? int($item->{size}) : 1;
    $width = 1 if $width < 1;
    $item->default_handler(0, '%0%W' . (' ' x $width), '', 1);
}

# Full-width black context line above the clock. Like the
# blank row, it reserves a real cell even when the bar contains no other items.
sub matrix_sidebar_blue_separator {
    my ($item, $get_size_only) = @_;
    return unless $item;

    if ($get_size_only) {
        $item->{min_size} = 1;
        $item->{max_size} = 4096;
        return;
    }

    my $width = defined($item->{size}) ? int($item->{size}) : 1;
    $width = 1 if $width < 1;
    # Match the clock's one-cell left inset and black background.
    my $label = matrix_blue_bar_text($width);
    $item->default_handler(0, '%0%W' . pmu_safe_status_text($label)
        . (' ' x ($width - matrix_text_width($label))), '', 1);
}

# The topic row has two explicit meanings and never reuses data from the item
# which was active previously:
#   CHANNEL -> the channel topic
#   QUERY   -> the latest known nick!ident@host of that correspondent
# Incoming PM signals contain the authoritative ident@host. Cache only a small
# bounded set in memory; do not issue WHOIS requests merely to paint this row.
my %matrix_query_hostmasks;
my $MATRIX_QUERY_HOSTMASK_LIMIT = 512;

sub matrix_query_hostmask_key {
    my ($server, $nick) = @_;
    return '' unless $server && defined($nick) && length($nick);
    my $tag = $server->{tag} // '';
    return '' unless length $tag;
    return lc($tag) . "\0" . matrix_irc_casefold($server, matrix_decode_valid_utf8($nick));
}

sub matrix_query_hostmask_prune {
    return if scalar(keys %matrix_query_hostmasks)
        <= $MATRIX_QUERY_HOSTMASK_LIMIT;

    my @oldest = sort {
        ($matrix_query_hostmasks{$a}{seen} // 0)
            <=> ($matrix_query_hostmasks{$b}{seen} // 0)
    } keys %matrix_query_hostmasks;
    while (scalar(keys %matrix_query_hostmasks)
        > $MATRIX_QUERY_HOSTMASK_LIMIT && @oldest) {
        delete $matrix_query_hostmasks{shift @oldest};
    }
}

sub matrix_query_hostmask_remember {
    my ($server, $nick, $address) = @_;
    return if $matrix_unloading;
    return unless $server && defined($nick) && length($nick);
    return unless defined($address) && length($address);

    $nick = matrix_terminal_plain_text($nick);
    $address = matrix_terminal_plain_text($address);
    $nick =~ s/\s+//g;
    $address =~ s/\s+//g;
    return unless length($nick) && length($address);

    $nick = substr($nick, 0, 128);
    $address = substr($address, 0, 512);
    my $key = matrix_query_hostmask_key($server, $nick);
    return unless length $key;

    $matrix_query_hostmasks{$key} = {
        nick    => $nick,
        address => $address,
        seen    => time(),
    };
    matrix_query_hostmask_prune();
    Irssi::statusbar_items_redraw('matrix_sidebar_topic');
}

sub matrix_query_hostmask_for_item {
    my ($query) = @_;
    return '' unless $query && $query->{server};

    my $nick = matrix_terminal_plain_text(
        $query->{visible_name} || $query->{name} || ''
    );
    return '' unless length $nick;

    my $key = matrix_query_hostmask_key($query->{server}, $query->{name} // $nick);
    my $entry = length($key) ? $matrix_query_hostmasks{$key} : undef;
    my $address = $entry ? ($entry->{address} // '') : '';

    # Some Irssi builds expose address directly on QUERY. Use it only as a
    # fallback; the message signal remains the portable source.
    if (!length($address) && defined($query->{address})) {
        $address = matrix_terminal_plain_text($query->{address});
        $address =~ s/\s+//g;
    }

    return length($address) ? $nick . '!' . $address : $nick;
}

sub matrix_query_hostmask_forget {
    return if $matrix_unloading;
    my ($server, $nick) = @_;
    my $key = matrix_query_hostmask_key($server, $nick);
    delete $matrix_query_hostmasks{$key} if length $key;
    Irssi::statusbar_items_redraw('matrix_sidebar_topic');
}

sub matrix_query_hostmask_nick_changed {
    return if $matrix_unloading;
    my ($server, $new_nick, $old_nick, $address) = @_;
    return unless $server && defined($new_nick) && defined($old_nick);

    my $old_key = matrix_query_hostmask_key($server, $old_nick);
    my $entry = length($old_key)
        ? delete $matrix_query_hostmasks{$old_key}
        : undef;
    my $known_address = defined($address) && length($address)
        ? $address
        : ($entry ? $entry->{address} : '');
    matrix_query_hostmask_remember(
        $server, $new_nick, $known_address,
    ) if defined($known_address) && length($known_address);
    Irssi::statusbar_items_redraw('matrix_sidebar_topic');
}

sub matrix_query_hostmask_server_disconnected {
    return if $matrix_unloading;
    my ($server) = @_;
    return unless $server;
    my $tag = lc($server->{tag} // '');
    return unless length $tag;
    my $prefix = $tag . "\0";
    delete $matrix_query_hostmasks{$_}
        for grep { index($_, $prefix) == 0 } keys %matrix_query_hostmasks;
    Irssi::statusbar_items_redraw('matrix_sidebar_topic');
}

sub matrix_topic_changed {
    return if $matrix_unloading;
    my ($channel) = @_;
    my $window = Irssi::active_win();
    my $active = $window ? $window->{active} : undef;
    return unless $channel && $active && $channel->{_irssi}
        && ($active->{_irssi} // 0) == $channel->{_irssi};
    Irssi::statusbar_items_redraw('matrix_sidebar_topic');
}
Irssi::signal_add_last('channel topic changed', 'matrix_topic_changed');

# Paint the full topic/QUERY row, including the unused tail of a shorter topic.
sub matrix_sidebar_topic {
    my ($item, $get_size_only) = @_;
    return unless $item;

    if ($get_size_only) {
        $item->{min_size} = 0;
        $item->{max_size} = 4096;
        return;
    }

    my $window = Irssi::active_win();
    if (defined &netbar_sidebar_is_window
        && $window
        && netbar_sidebar_is_window($window)
        && defined &netbar_sidebar_content_window) {
        $window = netbar_sidebar_content_window();
    }

    my $active = $window ? $window->{active} : undef;
    my $type = $active ? uc($active->{type} // '') : '';
    my $is_query = $active
        && ($type eq 'QUERY' || ref($active) =~ /Query/i);
    my $is_channel = $active
        && ($type eq 'CHANNEL' || ref($active) =~ /Channel/i);

    my $topic_plain = '';
    if ($matrix_privacy) { $topic_plain = ''; }
    elsif ($is_query) {
        $topic_plain = matrix_query_hostmask_for_item($active);
    }
    elsif ($is_channel && matrix_channel_hidden($active)) {
        $topic_plain = $matrix_hidden_label;
    }
    elsif ($is_channel && defined($active->{topic})) {
        $topic_plain = $active->{topic};
    }
    $topic_plain = matrix_terminal_plain_text($topic_plain);

    my $width = defined($item->{size}) ? int($item->{size}) : 0;
    my $topic_room = $width > 0 ? $width - 1 : 0;
    $topic_room = 0 if $topic_room < 0;
    $topic_plain = matrix_text_truncate_cells($topic_plain, $topic_room)
        if $width > 0 && matrix_text_width($topic_plain) > $topic_room;
    my $padding = $width - 1 - matrix_text_width($topic_plain);
    $padding = 0 if $padding < 0;

    # Keep the one-cell topic indent on black.
    $item->default_handler(
        0,
        '%0%W$0-',
        ' ' . $topic_plain . (' ' x $padding),
        1,
    );
}

Irssi::statusbar_item_register(
    'matrix_sidebar_topic',
    0,
    'matrix_sidebar_topic',
);
Irssi::signal_add_last(
    'server disconnected',
    'matrix_query_hostmask_server_disconnected',
);


my $matrix_drawn_clock = '';
sub matrix_clock_text {
    return strftime(Irssi::settings_get_bool('matrix_clock_seconds')
        ? '%H:%M:%S' : '%H:%M', localtime());
}

sub matrix_dark_tick {
    return if $matrix_unloading;
    netbar_expire_timed_mutes();
    if ($matrix_privacy) {
        matrix_defer_paint('cursor',1);
        matrix_clock_pulse();
    }
    matrix_visual_sync();
    netbar_sidebar_buffer_watch() if defined &netbar_sidebar_buffer_watch;

    # The native renderer hides the hardware cursor whenever it moves to
    # a status item. Do not start a paint cycle if the display hasn't changed.
    if (Irssi::settings_get_bool('network_statusbars_enabled')
            && !$matrix_privacy && $matrix_drawn_clock ne matrix_clock_text()) {
        Irssi::statusbar_items_redraw('matrix_sidebar_clock');
    }

    # Geometry remains a read-mostly watchdog and schedules a repaint only
    # after a real terminal/split size change.
    netbar_sidebar_resize_watchdog()
        if defined &netbar_sidebar_resize_watchdog;
}

# The retained panel uses the current foreground even during a busy burst.
# Never use SGR 5: some terminals map blink to a bright background.
my $matrix_alert_bright = 1;
sub matrix_number_colour {
    return $matrix_alert_bright ? '%G' : '%K';
}
my $matrix_number_timer;

# PM display is shared by sidebar rows and keyboard navigation. Network
# identity stays in the entry/hitbox; the parent network header supplies it.
sub matrix_sidebar_render_activity_entry {
    my ($entry, $max_plain_length) = @_;
    return undef unless $entry;
    $max_plain_length = 4096 unless defined($max_plain_length) && $max_plain_length > 0;
    my $number_width = matrix_text_width(($entry->{refnum} // '') . '/');
    my $age = $entry->{unread} ? matrix_pm_age_label($entry->{last_incoming}, 'min') : '';
    my $notice = $entry->{unread}
        ? ' (' . ($entry->{unread_count} || 1) . ')' : '';
    my $age_suffix = length($age) ? ' · ' . $age : '';
    $age_suffix = '' if $max_plain_length - matrix_text_width($notice . $age_suffix) < $number_width + 1;
    $notice = '' if $max_plain_length - matrix_text_width($notice . $age_suffix) < $number_width + 1;
    my $suffix = $notice . $age_suffix;
    my $rendered = pmu_render_stack_entry(
        $entry, $max_plain_length - matrix_text_width($suffix),
    );
    return undef unless $rendered;
    if ($entry->{unread} && defined($entry->{refnum})) {
        my $number = int($entry->{refnum});
        my $prefix = $number . '/';
        if (index($rendered->{plain}, $prefix) == 0) {
            my $label = pmu_unread_number_colour() . $number;
            if (Irssi::settings_get_bool('matrix_blink_numbers')) {
                $rendered->{alert_number} = $number;
                $label = matrix_number_colour() . $number;
            }
            $rendered->{text} = $label . '%W/'
                . pmu_safe_status_text(substr($rendered->{plain}, length($prefix))) . '%W';
        }
    }
    $rendered->{plain} .= $suffix;
    $rendered->{text} .= '%K' . $notice . $age_suffix . '%W';
    return $rendered;
}

sub matrix_sidebar_activity_data {
    my @all;
    if (defined(&netbar_connected_networks)
        && defined(&pmu_network_stack_entries)
        && defined(&pmu_render_stack_entry)) {
        for my $network (netbar_connected_networks()) {
            for my $entry (pmu_network_stack_entries($network)) {
                next unless lc(netbar_network_name_for_server($entry->{query}->{server})) eq lc($network);
                my $rendered = matrix_sidebar_render_activity_entry(
                    $entry,
                    4096,
                );
                next unless $rendered && length($rendered->{plain} // '');
                push @all, {
                    plain            => $rendered->{plain},
                    text             => $rendered->{text},
                    is_unread        => $rendered->{unread} ? 1 : 0,
                    type             => 'QUERY',
                    tag              => $rendered->{tag} // '',
                    name             => $rendered->{nick} // '',
                    sidebar_activity => 1,
                    immediate_close  => 0,
                    source_entry     => $entry,
                };
            }
        }
    }

    return { all => \@all, total => scalar @all };
}

sub matrix_pm_entries_for_network {
    my ($network) = @_;
    return grep {
        lc(netbar_network_name_for_server($_->{query}->{server})) eq lc($network)
    } pmu_network_stack_entries($network);
}

our $matrix_measure_pm_width;
sub matrix_pm_page_data {
    my ($network, $count_all, $existing) = @_;
    my @entries = $existing ? @$existing : matrix_pm_entries_for_network($network);
    if (defined $matrix_measure_pm_width) {
        for my $e (@entries) {
            my $cells = matrix_text_width($e->{refnum} . '/' . $e->{plain_nick} . ' (999) · 9999d');
            $matrix_measure_pm_width = $cells if $cells > $matrix_measure_pm_width;
        }
    }
    # Count messages across all pages, including conversations off screen.
    my $pending = 0;
    if ($count_all) {
        $pending += $_->{unread_count} || 0 for @entries;
    }
    my $total = scalar @entries;
    my $max = $total > $MATRIX_PM_PAGE_SIZE ? $total - $MATRIX_PM_PAGE_SIZE : 0;
    my $offset = $matrix_pm_page_offset{lc $network} // 0;
    $offset = $max if $offset > $max;
    $offset = 0 if $offset < 0;
    $matrix_pm_page_offset{lc $network} = $offset;
    my @visible = @entries ? @entries[$offset .. ($total - 1 < $offset + $MATRIX_PM_PAGE_SIZE - 1
        ? $total - 1 : $offset + $MATRIX_PM_PAGE_SIZE - 1)] : ();
    return { entries => \@visible, total => $total, pending => $pending, before => $offset,
        after => $total - $offset - scalar(@visible) };
}

sub matrix_pm_scroll_network {
    my ($network, $direction) = @_;
    return unless defined($network) && length($network);
    my $page = matrix_pm_page_data($network);
    return if $direction < 0 ? !$page->{before} : !$page->{after};
    $matrix_pm_page_offset{lc $network} += $direction < 0 ? -1 : 1;
    netbar_schedule_refresh();
}

# Keyboard navigation includes all queries, even those beyond the ten-row page.
sub matrix_sidebar_pm_reveal_query_entry {
    my ($entry) = @_;
    return unless $entry && $entry->{query} && $entry->{query}->{server};
    my $network = netbar_network_name_for_server($entry->{query}->{server});
    my @entries = matrix_pm_entries_for_network($network);
    my $page = matrix_pm_page_data($network, 0, \@entries);
    my $key = pmu_query_key_from_parts($entry->{tag}, $entry->{nick});
    for my $index (0 .. $#entries) {
        next unless pmu_query_key_from_parts($entries[$index]->{tag}, $entries[$index]->{nick}) eq $key;
        if ($index < $page->{before} || $index >= $page->{before} + $MATRIX_PM_PAGE_SIZE) {
            $matrix_pm_page_offset{lc $network} = $index < $page->{before}
                ? $index : $index - $MATRIX_PM_PAGE_SIZE + 1;
        }
        last;
    }
    netbar_sidebar_follow_active();
}

# Fixed-width clock on its own black footer row.
# The complete clock is bright white. Message timestamps keep their separate
# dark-bracket/bright-time palette in the normal Irssi message formats.
sub matrix_sidebar_clock {
    my ($item, $get_size_only) = @_;
    return unless $item;

    my $shown_time = matrix_clock_text();
    $shown_time =~ s/%/%%/g;
    my $clock_plain = ' [' . $shown_time . ']';

    if ($get_size_only) {
        $item->{min_size} = matrix_text_width($clock_plain);
        $item->{max_size} = matrix_text_width($clock_plain);
        return;
    }

    $matrix_drawn_clock = $shown_time;
    my $clock_text = $matrix_privacy ? '%0'.(' ' x length($clock_plain))
        : '%0%W [%W' . $shown_time . '%W]';
    $item->default_handler(
        0,
        $clock_text,
        '',
        1,
    );
}

sub matrix_sidebar_context_label {
    my $window = Irssi::active_win();
    return 'Status' unless $window;
    my $active = $window->{active};
    my $server = $active && $active->{server}
        ? $active->{server} : $window->{active_server};
    my $network = $server ? (netbar_server_tag($server)
        || netbar_network_name_for_server($server)) : '';
    my $target = $active && length($active->{name} // '')
        ? $active->{name} : 'Status';
    $target = $matrix_hidden_label if matrix_channel_hidden($active);
    return matrix_terminal_plain_text(
        length($network) ? $network . ' / ' . $target : $target,
    );
}

Irssi::statusbar_item_register('matrix_dark_fill', 0, 'matrix_dark_fill');
Irssi::statusbar_item_register(
    'matrix_sidebar_blue_separator', 0, 'matrix_sidebar_blue_separator',
);
Irssi::statusbar_item_register(
    'matrix_sidebar_blank_row',
    0,
    'matrix_sidebar_blank_row',
);
Irssi::statusbar_item_register(
    'matrix_sidebar_clock',
    0,
    'matrix_sidebar_clock',
);
# ============================================================================
# pm_unread.pl
# ============================================================================
{
# Unread entries are stored as: network-tag + nick.
my %unread;

sub matrix_pm_unread_records { return values %unread; }

# Keep a PM when either source still reports incoming activity. Irssi's
# per-item flag also covers messages received before MATRIX was loaded.
# The shared window can contain several items and is not authoritative.
sub pmu_keep_unread_query {
    my ($query) = @_;
    return 1 unless pmu_is_query($query) && $query->{server};
    return 1 if exists $unread{pmu_query_key_from_item($query)};
    return ($query->{data_level} // 0) >= 2;
}

sub matrix_pm_unread_total {
    # One unread entry per server tag and nick. Repeated messages update the
    # per-conversation message count without increasing the blue-bar total.
    return scalar keys %unread;
}
my %pmu_focus_timers;
my $pmu_gc_timer;
my $pmu_final_redraw_timer;
my %last_query_by_tag;  # one actually viewed/sent QUERY remembered per network tag


sub pmu_server_tag {
    my ($server) = @_;
    return '' unless defined $server;
    return defined $server->{tag} ? $server->{tag} : '';
}

sub pmu_normalise_nick {
    my ($nick, $server) = @_;
    return matrix_irc_casefold($server, $nick);
}

sub pmu_unread_key {
    my ($server, $nick) = @_;
    # Server tags are case-insensitive identifiers. Use the same canonical key
    # as the Act renderer so reconnects or case-only tag spelling changes cannot
    # leave an unread marker which a click cannot find and remove.
    return lc(pmu_server_tag($server)) . "\0" . pmu_normalise_nick($nick, $server);
}

sub pmu_is_own_nick {
    my ($server, $nick) = @_;
    return 0 unless defined $server && defined $nick;

    my $own_nick = defined $server->{nick} ? $server->{nick} : '';
    return 0 if $own_nick eq '';

    return pmu_normalise_nick($nick, $server) eq pmu_normalise_nick($own_nick, $server);
}

sub pmu_is_query {
    my ($item) = @_;
    return 0 unless defined $item;

    return 1 if defined $item->{type} && uc($item->{type}) eq 'QUERY';
    return ref($item) =~ /Query/i ? 1 : 0;
}

sub pmu_item_matches_query {
    my ($item, $server, $nick) = @_;
    return 0 unless pmu_is_query($item);
    return 0 unless defined $item->{name};
    return 0 unless pmu_server_tag($item->{server}) eq pmu_server_tag($server);

    return pmu_normalise_nick($item->{name}, $server) eq pmu_normalise_nick($nick, $server);
}

sub pmu_query_is_visible {
    my ($server, $nick) = @_;
    my $window = Irssi::active_win();
    return 0 unless defined $window;
    return 0 if matrix_window_scrolled($window);
    return pmu_item_matches_query($window->{active}, $server, $nick);
}

sub pmu_query_key_from_parts {
    my ($tag, $nick) = @_;
    $tag  = '' unless defined $tag;
    $nick = '' unless defined $nick;
    my $server = length($tag) ? Irssi::server_find_tag($tag) : undef;
    return lc($tag) . "\0" . pmu_normalise_nick($nick, $server);
}

sub pmu_query_key_from_item {
    my ($item) = @_;
    return '' unless pmu_is_query($item) && defined($item->{name});
    return pmu_query_key_from_parts(pmu_server_tag($item->{server}), $item->{name});
}

sub pmu_find_query {
    my ($tag, $nick) = @_;
    return undef unless defined($nick) && length($nick);

    if (defined($tag) && length($tag)) {
        my $server = Irssi::server_find_tag($tag);
        return undef unless $server;
        return eval { $server->query_find($nick) };
    }

    return eval { Irssi::query_find($nick) };
}

sub pmu_network_name_for_tag {
    my ($tag) = @_;
    $tag = '' unless defined $tag;

    my $server = length($tag) ? Irssi::server_find_tag($tag) : undef;
    return netbar_network_name_for_server($server) if $server;
    return $tag;
}

sub pmu_tag_matches_network {
    my ($tag, $network) = @_;
    return 1 unless defined($network) && length($network);

    $tag = '' unless defined $tag;
    return 1 if lc($tag) eq lc($network);

    my $resolved = pmu_network_name_for_tag($tag);
    return length($resolved) && lc($resolved) eq lc($network) ? 1 : 0;
}

# Remember one QUERY per network, but only after it was actually displayed.
# Merely receiving a PM or automatically creating a background QUERY never
# changes the remembered conversation for that network.
sub pmu_remember_query_item {
    my ($item) = @_;
    return 0 unless pmu_is_query($item);
    return 0 unless defined($item->{name}) && length($item->{name});

    my $window = eval { $item->window() };
    my $active = Irssi::active_win();
    return 0 unless $window && $active;
    return 0 unless defined($window->{refnum}) && defined($active->{refnum});
    return 0 unless int($window->{refnum}) == int($active->{refnum});

    my $tag = pmu_server_tag($item->{server});
    my $tag_key = lc($tag);
    my $new_key = pmu_query_key_from_parts($tag, $item->{name});
    my $old = $last_query_by_tag{$tag_key};
    my $old_key = $old
        ? pmu_query_key_from_parts($old->{tag}, $old->{nick})
        : '';

    $last_query_by_tag{$tag_key} = {
        tag  => $tag,
        nick => $item->{name},
        seen => time(),
    };

    pmu_redraw_statusbar() if $new_key ne $old_key;
    return 1;
}

# Compatibility helper retained for external callers; not the active panel renderer.
sub pmu_remember_active_query {
    my ($window, $item) = @_;
    $window = Irssi::active_win() unless $window;
    return 0 unless $window;
    $item = $window->{active} unless $item;
    return pmu_remember_query_item($item);
}

sub pmu_forget_query_item {
    my ($item) = @_;
    return 0 unless pmu_is_query($item) && $item->{server};

    my $tag = pmu_server_tag($item->{server});
    my $tag_key = lc($tag);
    my $last = $last_query_by_tag{$tag_key};
    return 0 unless $last;

    my $item_key = pmu_query_key_from_item($item);
    return 0 if $item_key eq '';

    my $last_key = pmu_query_key_from_parts($last->{tag}, $last->{nick});
    return 0 unless $item_key eq $last_key;

    delete $last_query_by_tag{$tag_key};
    pmu_redraw_statusbar();
    return 1;
}

# Return the newest live remembered QUERY for one network. Destroyed or
# renamed-away attack windows are removed immediately, so a MASS flood cannot
# leave stale names beside a network header.
sub pmu_last_query_entry {
    my ($wanted_network) = @_;

    my @tag_keys = sort {
        ($last_query_by_tag{$b}->{seen} || 0)
            <=> ($last_query_by_tag{$a}->{seen} || 0)
    } keys %last_query_by_tag;

    for my $tag_key (@tag_keys) {
        my $last = $last_query_by_tag{$tag_key};
        next unless $last;
        next unless pmu_tag_matches_network($last->{tag}, $wanted_network);

        my $query = pmu_find_query($last->{tag}, $last->{nick});
        if (!$query) {
            delete $last_query_by_tag{$tag_key};
            next;
        }

        $last->{nick} = $query->{name}
            if defined($query->{name}) && length($query->{name});

        return {
            tag   => $last->{tag},
            nick  => $last->{nick},
            query => $query,
            first => $last->{seen} || 0,
        };
    }

    return undef;
}

sub pmu_unread_number_colour {
    # Unread PM numbers use one steady activity colour, like Irssi's Act item.
    return '%G';
}

sub pmu_redraw_statusbar {
    return if $matrix_unloading;
    matrix_alerts_redraw();
    # All PM rows now live in the network panel. Its persistent buffer patches
    # only changed lines, including a minute-age update or acknowledgement.
    netbar_schedule_refresh() if defined &netbar_schedule_refresh;
}

sub pmu_safe_status_text {
    my ($text) = @_;
    $text = '' unless defined $text;
    $text =~ s/[\x00-\x1f\x7f-\x9f]//g;
    # Curly braces are Irssi theme-control delimiters. Keep hostile or unusual
    # nicks from being interpreted as a format block inside a statusbar row.
    $text =~ tr/{}/()/;
    $text =~ s/%/%%/g;
    return $text;
}

# Return the Irssi window number containing the query.  The lookup is done
# dynamically so the displayed number follows /WINDOW MOVE and automatic
# window renumbering.
sub pmu_query_window_refnum {
    my ($entry) = @_;
    return undef unless defined $entry && defined $entry->{nick};

    my $query;

    if (defined $entry->{tag} && $entry->{tag} ne '') {
        my $server = Irssi::server_find_tag($entry->{tag});
        $query = eval { $server->query_find($entry->{nick}) }
            if defined $server;
    }
    else {
        $query = eval { Irssi::query_find($entry->{nick}) };
    }

    if (defined $query) {
        my $window = eval { $query->window() };
        if (defined $window && defined $window->{refnum}) {
            return int($window->{refnum});
        }
    }

    # Used mainly by /pmtest when no real query exists yet.
    return $entry->{refnum_hint}
        if defined $entry->{refnum_hint} && $entry->{refnum_hint} =~ /^\d+$/;

    return undef;
}

# Return the real QUERY object for an unread entry. Unlike
# pmu_query_window_refnum(), this never uses a diagnostic refnum hint.
sub pmu_entry_query {
    my ($entry) = @_;
    return undef unless defined $entry && defined $entry->{nick};

    if (defined $entry->{tag} && $entry->{tag} ne '') {
        my $server = Irssi::server_find_tag($entry->{tag});
        return undef unless $server;
        return eval { $server->query_find($entry->{nick}) };
    }

    return eval { Irssi::query_find($entry->{nick}) };
}

# Remove alerts whose QUERY was already destroyed. The query-destroyed signal
# handles the normal case immediately; this timer is a fallback for Irssi builds
# where a rapid create/destroy burst can outrun the signal ordering.
sub pmu_prune_stale_entries {
    my $orphan_seconds = Irssi::settings_get_int('pm_unread_orphan_seconds');
    $orphan_seconds = 5 if !defined($orphan_seconds) || $orphan_seconds < 1;

    my $now = time();
    my $removed = 0;
    for my $key (keys %unread) {
        my $entry = $unread{$key};
        next if pmu_entry_query($entry);
        next if defined($entry->{refnum_hint}); # keep explicit /pmtest entries
        next if $now - ($entry->{first} // $now) < $orphan_seconds;
        delete $unread{$key};
        delete $matrix_pm_last_incoming{$key};
        delete $matrix_pm_last_chat{$key};
        delete $matrix_pm_recent{$key};
        $removed++;
    }

    pmu_redraw_statusbar() if $removed;
}

# Build clickable ranges for the QUERY labels which survived width trimming.
# Coordinates are relative to the beginning of the plain PM fragment.
sub pmu_fragment_click_ranges {
    my ($plain, $labels_ref) = @_;
    $plain = '' unless defined $plain;
    $labels_ref = [] unless ref($labels_ref) eq 'ARRAY';

    my @ranges;
    my $cursor = 0;
    for my $label (@$labels_ref) {
        next unless $label && defined($label->{plain}) && length($label->{plain});
        my $start = index($plain, $label->{plain}, $cursor);
        next if $start < 0;

        push @ranges, {
            start => $start,
            end   => $start + length($label->{plain}) - 1,
            tag   => $label->{tag} // '',
            nick  => $label->{nick} // '',
        };
        $cursor = $start + length($label->{plain});
    }
    return \@ranges;
}

sub pmu_fragment_for_network {
    my ($wanted_network, $max_plain_length) = @_;
    $max_plain_length = 4096
        if !defined($max_plain_length) || $max_plain_length < 1;

    my $last = pmu_last_query_entry($wanted_network);
    my $last_key = $last
        ? pmu_query_key_from_parts($last->{tag}, $last->{nick})
        : '';

    my @entries = sort {
        $a->{first} <=> $b->{first}
            || pmu_normalise_nick($a->{nick}) cmp pmu_normalise_nick($b->{nick})
    } grep {
        pmu_tag_matches_network($_->{tag}, $wanted_network)
    } values %unread;

    my $last_is_unread = 0;
    my @other_entries;
    for my $entry (@entries) {
        my $key = pmu_query_key_from_parts($entry->{tag}, $entry->{nick});
        if ($last && $key eq $last_key) {
            $last_is_unread = 1;
            next;
        }
        push @other_entries, $entry;
    }

    return ('', '', []) unless $last || @other_entries;

    my $last_label;
    if ($last) {
        my $nick = pmu_safe_status_text($last->{nick});
        my $window = eval { $last->{query}->window() };
        my $refnum = $window && defined($window->{refnum})
            ? int($window->{refnum})
            : undef;

        if (defined $refnum) {
            my $number_colour = $last_is_unread
                ? pmu_unread_number_colour()
                : '%w';
            my $last_plain = $refnum . '/' . $nick;
            $last_label = {
                plain => $last_plain,
                # Only the unread window number lights steadily in the
                # activity colour. /nick stays white.
                text  => $number_colour . $refnum . '%w/' . $nick . '%K',
                tag   => $last->{tag} // '',
                nick  => $last->{nick} // '',
            };
        }
        else {
            $last_label = {
                plain => $nick,
                text  => '%W' . $nick . '%K',
                tag   => $last->{tag} // '',
                nick  => $last->{nick} // '',
            };
        }
    }

    my $max_nicks = Irssi::settings_get_int('pm_unread_max_nicks');
    $max_nicks = 5 if !defined $max_nicks || $max_nicks < 1;

    my @labels;
    my $limit = @other_entries < $max_nicks
        ? scalar(@other_entries)
        : $max_nicks;
    for my $index (0 .. $limit - 1) {
        my $entry = $other_entries[$index];
        my $nick = pmu_safe_status_text($entry->{nick});
        my $refnum = pmu_query_window_refnum($entry);
        my $number_colour = pmu_unread_number_colour();

        my $plain = defined($refnum) ? $refnum . '/' . $nick : $nick;
        my $text = defined($refnum)
            ? $number_colour . $refnum . '%w/' . $nick . '%K'
            : '%w' . $nick . '%K';

        push @labels, {
            plain => $plain,
            text  => $text,
            tag   => $entry->{tag} // '',
            nick  => $entry->{nick} // '',
        };
    }

    my $hidden = scalar(@other_entries) - scalar(@labels);

    # The remembered QUERY has priority. Unread entries are trimmed from the
    # right first; a compact +N remains when possible. :.: is always gray.
    while (1) {
        my @plain_parts = map { $_->{plain} } @labels;
        my @text_parts  = map { $_->{text}  } @labels;
        push @plain_parts, '+' . $hidden if $hidden > 0;
        push @text_parts,  '%W+' . $hidden . '%K' if $hidden > 0;

        my $unread_plain = join(', ', @plain_parts);
        my $unread_text  = join('%K, ', @text_parts);

        my ($plain, $text) = ('', '');
        if ($last_label && length($unread_plain)) {
            $plain = $last_label->{plain} . ' :.:  ' . $unread_plain;
            $text  = $last_label->{text} . '%K :.:  ' . $unread_text;
        }
        elsif ($last_label) {
            $plain = $last_label->{plain};
            $text  = $last_label->{text};
        }
        else {
            $plain = $unread_plain;
            $text  = $unread_text;
        }

        if (length($plain) <= $max_plain_length) {
            my @visible = ($last_label ? ($last_label) : (), @labels);
            return (
                $text,
                $plain,
                pmu_fragment_click_ranges($plain, \@visible),
            );
        }

        if (@labels) {
            pop @labels;
            $hidden++;
            next;
        }

        # Show the remembered QUERY by itself only when no unread entry would
        # be hidden. New PW always has priority over a merely remembered chat.
        if ($last_label && $hidden == 0
            && length($last_label->{plain}) <= $max_plain_length) {
            my @visible = ($last_label);
            return (
                $last_label->{text},
                $last_label->{plain},
                pmu_fragment_click_ranges($last_label->{plain}, \@visible),
            );
        }
        last;
    }

    # On a very narrow terminal collapse every unread conversation into +N.
    # Include the remembered QUERY when that same QUERY is also unread.
    my $total = scalar(@other_entries) + ($last_is_unread ? 1 : 0);
    my $fallback_plain = '+' . $total;
    my $fallback_text  = '%W+' . $total . '%K';
    return $total > 0 && length($fallback_plain) <= $max_plain_length
        ? ($fallback_text, $fallback_plain, [])
        : ('', '', []);
}

# Compatibility helper retained for external callers; not the active panel renderer.
sub pmu_network_fragment {
    my ($network, $max_plain_length) = @_;
    return pmu_fragment_for_network($network, $max_plain_length);
}

# Return one ordered PM list for a network. Sidebar and keyboard navigation use
# a stable order based on Irssi window numbers. Opening or clicking
# a QUERY must never move it to the first position; only an actual window-number
# change or closing/opening a QUERY may change the visible order.
sub pmu_plain_status_text {
    my ($text) = @_;
    $text = matrix_terminal_plain_text($text);
    $text =~ tr/{}/()/;
    return $text;
}

sub pmu_stack_entry_data {
    my ($query, $is_unread) = @_;
    return undef unless pmu_is_query($query);
    return undef unless $query->{server} && defined($query->{name})
        && length($query->{name});

    my $window = eval { $query->window() };
    return undef unless $window && defined($window->{refnum});

    my $nick = $query->{name};
    my $visible = pmu_query_is_visible($query->{server}, $nick) ? 1 : 0;
    # Visibility is the final authority. Even if an older/stale unread key is
    # still present during the same signal frame, an actively displayed QUERY
    # must never be rendered with the notification colour.
    $is_unread = 0 if $visible;
    my $number_colour = $is_unread
        ? pmu_unread_number_colour()
        : ($visible ? '%W' : '%w');

    return {
        query         => $query,
        tag           => pmu_server_tag($query->{server}),
        nick          => $nick,
        plain_nick    => pmu_plain_status_text($nick),
        last_incoming => $matrix_pm_last_incoming{pmu_unread_key($query->{server}, $nick)},
        refnum        => int($window->{refnum}),
        unread        => $is_unread ? 1 : 0,
        unread_count  => $is_unread ? ($unread{pmu_unread_key($query->{server}, $nick)}->{count} // 0) : 0,
        number_colour => $number_colour,
    };
}

sub pmu_network_stack_entries {
    my ($wanted_network) = @_;

    # Display and keyboard navigation share newest-incoming-first PM order.
    # Acknowledging a query clears its alert without moving it again.
    my @unread_entries = sort {
        $a->{first} <=> $b->{first}
            || pmu_normalise_nick($a->{nick}) cmp pmu_normalise_nick($b->{nick})
    } grep {
        pmu_tag_matches_network($_->{tag}, $wanted_network)
    } values %unread;

    my %unread_by_key = map {
        pmu_query_key_from_parts($_->{tag}, $_->{nick}) => $_
    } @unread_entries;
    my %unread_keys = map { $_ => 1 } keys %unread_by_key;

    # Collect every live QUERY once. Window numbers break ties for queries
    # which have received no unread message during this script session.
    my @queries;
    my %seen;

    for my $query (Irssi::queries()) {
        next unless pmu_is_query($query);
        next unless $query->{server} && defined($query->{name})
            && length($query->{name});
        next unless pmu_tag_matches_network(
            pmu_server_tag($query->{server}),
            $wanted_network,
        );

        my $window = eval { $query->window() };
        next unless $window && defined($window->{refnum});

        my $key = pmu_query_key_from_parts(
            pmu_server_tag($query->{server}),
            $query->{name},
        );
        next if $seen{$key}++;

        push @queries, {
            query  => $query,
            key    => $key,
            refnum => int($window->{refnum}),
            nick   => $query->{name},
        };
    }

    # Defensive fallback for a freshly-created unread entry which is not yet
    # present in Irssi::queries() during this exact signal callback.
    for my $unread_entry (@unread_entries) {
        my $key = pmu_query_key_from_parts(
            $unread_entry->{tag},
            $unread_entry->{nick},
        );
        next if $seen{$key}++;

        my $query = pmu_entry_query($unread_entry);
        next unless $query;
        my $window = eval { $query->window() };
        next unless $window && defined($window->{refnum});

        push @queries, {
            query  => $query,
            key    => $key,
            refnum => int($window->{refnum}),
            nick   => $query->{name},
        };
    }

    @queries = sort {
        ($matrix_pm_recent{$b->{key}} // 0) <=> ($matrix_pm_recent{$a->{key}} // 0)
            || $a->{refnum} <=> $b->{refnum}
            || pmu_normalise_nick($a->{nick}) cmp pmu_normalise_nick($b->{nick})
    } @queries;

    my @result;
    for my $candidate (@queries) {
        my $entry = pmu_stack_entry_data(
            $candidate->{query},
            $unread_keys{$candidate->{key}} ? 1 : 0,
        );
        $entry->{unread_first} =
            $unread_by_key{$candidate->{key}}->{first} || 0
            if $entry && $unread_by_key{$candidate->{key}};
        push @result, $entry if $entry;
    }

    return @result;
}

sub pmu_render_stack_entry {
    my ($entry, $max_plain_length) = @_;
    return undef unless $entry;

    $max_plain_length = 4096
        if !defined($max_plain_length) || $max_plain_length < 1;

    my $prefix_plain = defined($entry->{refnum})
        ? int($entry->{refnum}) . '/'
        : '';
    my $nick_plain = $entry->{plain_nick} // '';
    my $room = $max_plain_length - matrix_text_width($prefix_plain);

    if ($room <= 0) {
        my $plain = matrix_text_truncate_cells($prefix_plain, $max_plain_length);
        return {
            %$entry,
            plain => $plain,
            text  => ($entry->{number_colour} // '%w')
                . pmu_safe_status_text($plain) . '%K',
        };
    }

    if (matrix_text_width($nick_plain) > $room) {
        $nick_plain = $room == 1
            ? '~'
            : matrix_text_truncate_cells($nick_plain, $room - 1) . '~';
    }

    my $plain = $prefix_plain . $nick_plain;
    my $text;
    if (length($prefix_plain)) {
        if ($entry->{unread}) {
            # matrix_sidebar_render_activity_entry() applies the final unread
            # nr/nick palette. Keep this compatibility renderer bright until
            # that wrapper has the complete, possibly truncated nickname.
            $text = pmu_unread_number_colour()
                . int($entry->{refnum}) . '%W/'
                . pmu_safe_status_text($nick_plain) . '%W';
        }
        else {
            # Match an idle channel's gray on the nick only.
            $text = '%w' . int($entry->{refnum}) . '%w/%K'
                . pmu_safe_status_text($nick_plain) . '%W';
        }
    }
    else {
        $text = ($entry->{unread} ? '%W' : '%K')
            . pmu_safe_status_text($nick_plain) . '%W';
    }

    return {
        %$entry,
        plain => $plain,
        text  => $text,
    };
}

# Build compact Act rows. The first configured batch (normally twelve QUERYs)
# is shown initially. Clicking +N expands another batch below the existing
# rows; it never replaces the already visible PMs. Every continuation row starts
# in exactly the same column as the first PM after Act:. At most one batch-size
# worth of real PM entries is placed in a physical row, although a narrow
# terminal may wrap earlier. +N is an extra control and may follow the sixth PM
# when there is enough room.
# Compatibility helper retained for external callers; not the active panel renderer.
sub pmu_inline_rows_for_network {
    my (
        $wanted_network,
        $visible_limit,
        $first_plain_width,
        $continuation_plain_width,
        $max_entries_per_row,
    ) = @_;

    $visible_limit = int($visible_limit // 0);
    $first_plain_width = int($first_plain_width // 0);
    $continuation_plain_width = int($continuation_plain_width // 0);
    $max_entries_per_row = int($max_entries_per_row // 0);
    $max_entries_per_row = 6 if $max_entries_per_row < 1;

    my @entries = pmu_network_stack_entries($wanted_network);
    my $total = scalar @entries;
    return {
        rows          => [],
        total         => 0,
        visible_count => 0,
        hidden_count  => 0,
    } unless $total && $visible_limit > 0
        && $first_plain_width > 0 && $continuation_plain_width > 0;

    my $visible_count = $total < $visible_limit ? $total : $visible_limit;
    my @selected = @entries[0 .. $visible_count - 1];
    my $hidden_count = $total - $visible_count;

    my @rows;
    my $row_width = $first_plain_width;
    my $row_entry_count = 0;
    my $row = {
        plain    => '',
        text     => '',
        segments => [],
    };

    my $finish_row = sub {
        return unless length($row->{plain});
        push @rows, $row;
        $row_width = $continuation_plain_width;
        $row_entry_count = 0;
        $row = {
            plain    => '',
            text     => '',
            segments => [],
        };
    };

    for my $entry (@selected) {
        # The sixth, eleventh, ... real PM always starts a new aligned row even
        # when an unusually wide terminal could still fit it on the previous one.
        $finish_row->() if $row_entry_count >= $max_entries_per_row;

        my $separator_plain = length($row->{plain}) ? ', ' : '';
        my $separator_text  = length($row->{plain}) ? '%K, %w' : '';

        # Render against a complete row first. This lets us distinguish a PM
        # which genuinely belongs on the next line from one which is itself
        # longer than the terminal and must be shortened.
        my $rendered = pmu_render_stack_entry($entry, $row_width);
        next unless $rendered && length($rendered->{plain});

        my $available = $row_width - matrix_text_width($row->{plain})
            - matrix_text_width($separator_plain);
        if (length($row->{plain})
            && matrix_text_width($rendered->{plain}) > $available) {
            $finish_row->();
            $separator_plain = '';
            $separator_text = '';
            $rendered = pmu_render_stack_entry($entry, $row_width);
            next unless $rendered && length($rendered->{plain});
        }

        my $segment_start = matrix_text_width($row->{plain})
            + matrix_text_width($separator_plain);
        $row->{plain} .= $separator_plain . $rendered->{plain};
        $row->{text}  .= $separator_text  . $rendered->{text};
        push @{ $row->{segments} }, {
            x_start => $segment_start,
            x_end   => $segment_start + matrix_text_width($rendered->{plain}) - 1,
            type    => 'QUERY',
            tag     => $rendered->{tag} // '',
            name    => $rendered->{nick} // '',
        };
        $row_entry_count++;
    }

    if ($hidden_count > 0) {
        my $more_plain = '+' . $hidden_count;
        my $more_text  = '%W+' . $hidden_count . '%K';
        my $separator_plain = length($row->{plain}) ? '  ' : '';
        my $separator_text  = length($row->{plain}) ? '%K  ' : '';

        if (length($row->{plain})
            && matrix_text_width($separator_plain) + matrix_text_width($more_plain)
                > $row_width - matrix_text_width($row->{plain})) {
            $finish_row->();
            $separator_plain = '';
            $separator_text = '';
        }

        my $segment_start = matrix_text_width($row->{plain})
            + matrix_text_width($separator_plain);
        $row->{plain} .= $separator_plain . $more_plain;
        $row->{text}  .= $separator_text  . $more_text;
        push @{ $row->{segments} }, {
            x_start => $segment_start,
            x_end   => $segment_start + matrix_text_width($more_plain) - 1,
            type    => 'PM_MORE',
            network => $wanted_network,
        };
    }

    $finish_row->();

    return {
        rows          => \@rows,
        total         => $total,
        visible_count => $visible_count,
        hidden_count  => $hidden_count,
    };
}

# Keyboard navigation uses the complete logical list, including conversations
# represented by +N. It follows the same stable window-number order as Act:, so
# selecting a QUERY never changes its position.
sub pmu_navigation_entries_for_network {
    my ($wanted_network) = @_;

    # Follow the exact order rendered in Act:. The previous implementation
    # sorted this list again by window number, so Alt+arrows could jump in a
    # different order than the PMs visible under the network header.
    return pmu_network_stack_entries($wanted_network);
}

# Compatibility renderer for an old standalone PM item. It follows the active
# network, while the real visible indicators are now attached to all headers.
sub pmu_clock_fragment {
    my ($max_plain_length) = @_;
    my $window = Irssi::active_win();
    my $item = $window ? $window->{active} : undef;
    my $server = $item && $item->{server} ? $item->{server} : undef;
    $server = $window->{active_server} if !$server && $window && $window->{active_server};
    $server = eval { Irssi::active_server() } if !$server;

    my $network = $server
        ? netbar_network_name_for_server($server)
        : undef;
    return pmu_fragment_for_network($network, $max_plain_length);
}

sub pmu_statusbar_text {
    my ($text, $plain) = pmu_clock_fragment(4096);
    return '' unless length($plain);
    return '%0%W ' . $text . ' %0%W';
}

sub pmu_draw_pm_unread {
    my ($item, $get_size_only) = @_;
    return unless defined $item;

    $get_size_only = 0 unless defined $get_size_only;
    my $text = pmu_statusbar_text();

    # Hide the item completely when there are no unread private messages.
    # Calling default_handler() with an empty value can render a literal "0"
    # on some Irssi/Perl builds, so collapse the item to zero width instead.
    if ($text eq '') {
        $item->{min_size} = 0;
        $item->{max_size} = 0;
        return;
    }

    $item->default_handler($get_size_only ? 1 : 0, $text, '', 1);
}

sub pmu_clear_query_item {
    my ($item) = @_;
    return 0 unless pmu_is_query($item);
    return 0 unless defined $item->{name};

    my $key = pmu_unread_key($item->{server}, $item->{name});
    return 0 unless exists $unread{$key};

    delete $unread{$key};
    delete $matrix_pm_last_incoming{$key};
    pmu_redraw_statusbar();
    return 1;
}

# Clear a stale unread marker even when Irssi did not create a QUERY object.
# The flood guard uses this after stopping a raw PRIVMSG before normal delivery.
sub pmu_clear_query_name {
    my ($server, $nick) = @_;
    return 0 unless $server && defined($nick) && length($nick);

    my $key = pmu_unread_key($server, $nick);
    return 0 unless exists $unread{$key};

    delete $unread{$key};
    delete $matrix_pm_last_incoming{$key};
    pmu_redraw_statusbar();
    return 1;
}

sub pmu_add_unread {
    my ($server, $nick, $refnum_hint) = @_;
    return unless defined $nick && $nick ne '';

    my $key = pmu_unread_key($server, $nick);

    if (exists $unread{$key}) {
        $unread{$key}->{count}++;
        $unread{$key}->{nick} = $nick;
        $unread{$key}->{refnum_hint} = $refnum_hint
            if defined $refnum_hint && $refnum_hint =~ /^\d+$/;
    }
    else {
        $unread{$key} = {
            nick        => $nick,
            tag         => pmu_server_tag($server),
            count       => 1,
            first       => time(),
            refnum_hint => (
                defined $refnum_hint && $refnum_hint =~ /^\d+$/
                    ? int($refnum_hint)
                    : undef
            ),
        };
    }

    pmu_redraw_statusbar();
}

sub pmu_focus_timer_key {
    my ($server, $nick) = @_;
    return lc(pmu_server_tag($server)) . "\t" . pmu_normalise_nick($nick, $server);
}

sub pmu_cancel_query_focus {
    my ($server, $nick) = @_;
    return unless $server && defined $nick;
    my $pending = delete $pmu_focus_timers{pmu_focus_timer_key($server, $nick)};
    Irssi::timeout_remove($pending->{timer}) if $pending && $pending->{timer};
}

sub pmu_signal_server_disconnected {
    my ($server) = @_;
    return unless $server;
    my $tag = lc(pmu_server_tag($server));
    my $prefix = $tag . "\0";
    # Irssi may retain QUERY windows after disconnect. Their old unread
    # state must not survive until the orphan timer (or a reconnect).
    delete $unread{$_} for grep { index($_, $prefix) == 0 } keys %unread;
    delete $last_query_by_tag{$tag};
    pmu_redraw_statusbar();
    for my $key (keys %pmu_focus_timers) {
        next unless lc($pmu_focus_timers{$key}->{tag}) eq $tag;
        my $pending = delete $pmu_focus_timers{$key};
        Irssi::timeout_remove($pending->{timer}) if $pending->{timer};
    }
}

# Never let a delayed /MSG claim a newer window or an in-progress reply.
sub pmu_focus_origin {
    my $win = Irssi::active_win() or return '';
    return '' unless $win->{_irssi};
    return join(':', $win->{_irssi}, $win->{active} ? ($win->{active}{_irssi} // '') : '',
        $win->{active_server} ? ($win->{active_server}{_irssi} // '') : '');
}

sub pmu_drop_stale_focus {
    my ($all) = @_;
    return unless %pmu_focus_timers;
    my $now = pmu_focus_origin();
    for my $key (keys %pmu_focus_timers) {
        next if !$all && $pmu_focus_timers{$key}{origin} eq $now;
        my $old = delete $pmu_focus_timers{$key};
        Irssi::timeout_remove($old->{timer}) if $old->{timer};
    }
}
# A submitted line clears $L. It must still supersede an older /MSG even
# if the channel and window never changed. A later PM schedules its own timer.
my @pmu_focus_input_signals = ('send text', 'message own_public',
                               'message irc own_action', 'message own_action');
sub pmu_cancel_pending_focus {
    pmu_drop_stale_focus(1) if %pmu_focus_timers;
}

sub pmu_focus_pending_query {
    my ($key) = @_;
    my $pending = delete $pmu_focus_timers{$key};
    return unless $pending;
    return if !$pending->{origin} || $pending->{origin} ne pmu_focus_origin();
    return if length(eval { Irssi::parse_special('$L') } // '');
    return unless Irssi::settings_get_bool('pm_focus_sent_messages');

    my $server = Irssi::server_find_tag($pending->{tag});
    return unless $server && $server->{connected};
    return unless length($pending->{connection} // '')
        && $pending->{connection} eq matrix_connection_identity($server);

    my $query = eval { $server->query_find($pending->{nick}) };

    # autocreate_own_query should normally have created it already. This
    # fallback covers slower builds/configurations without touching incoming PMs.
    if (!$query) {
        my $tag = $pending->{tag};
        return unless $tag =~ /\A[A-Za-z0-9_.:-]+\z/ && $tag !~ /\A-/;
        return if $pending->{nick} =~ /[\s\x00-\x1f\x7f,;]/
            || $pending->{nick} =~ /\A-/;
        Irssi::command('query -' . $tag . ' ' . $pending->{nick});
        $server = Irssi::server_find_tag($pending->{tag});
        return unless $server && $server->{connected}
            && $pending->{connection} eq matrix_connection_identity($server);
        $query = eval { $server->query_find($pending->{nick}) };
    }
    return unless $query;

    my $window = eval { $query->window() };
    return unless $window && defined($window->{refnum});
    my $dest_id = $window->{_irssi} or return;
    my $query_id = $query->{_irssi};
    return unless $query_id;

    my $active = Irssi::active_win();
    if (!$active || !defined($active->{refnum})
        || int($active->{refnum}) != int($window->{refnum})) {
        Irssi::command('window goto ' . int($window->{refnum}));
    }

    # WINDOW GOTO can synchronously invoke other scripts. Resolve the same
    # query again before using a native wrapper after that lifecycle boundary.
    $server = Irssi::server_find_tag($pending->{tag});
    return unless $server && $server->{connected}
        && $pending->{connection} eq matrix_connection_identity($server);
    $query = eval { $server->query_find($pending->{nick}) };
    return unless $query && ($query->{_irssi} // '') eq $query_id;
    my $focused = Irssi::active_win();
    return unless $focused && ($focused->{_irssi} // '') eq $dest_id;
    eval { $query->set_active(); };

    # Sending /MSG may automatically create and focus this QUERY. The unread
    # marker was already acknowledged in pmu_signal_own_private(); this delayed
    # step only resolves/focuses the final QUERY object and refreshes Act.
    $server = Irssi::server_find_tag($pending->{tag});
    return unless $server && $server->{connected}
        && $pending->{connection} eq matrix_connection_identity($server);
    $query = eval { $server->query_find($pending->{nick}) };
    return unless $query && ($query->{_irssi} // '') eq $query_id;
    pmu_remember_query_item($query);
    pmu_redraw_statusbar();
}

sub pmu_schedule_query_focus {
    my ($server, $nick) = @_;
    return unless Irssi::settings_get_bool('pm_focus_sent_messages');
    return unless $server && defined($nick) && length($nick);

    my $key = pmu_focus_timer_key($server, $nick);
    pmu_drop_stale_focus(1);

    my $pending = {
        origin => pmu_focus_origin(),
        tag   => pmu_server_tag($server),
        nick  => $nick,
        connection => matrix_connection_identity($server),
        timer => undef,
    };
    $pmu_focus_timers{$key} = $pending;
    $pending->{timer} = Irssi::timeout_add_once(
        200,
        'pmu_focus_pending_query',
        $key,
    );
}

sub pmu_signal_private_message {
    my ($server, $message, $nick, $address, $target) = @_;
    return unless defined $server && defined $nick && $nick ne '';

    # Ignore echoes/backlog lines attributed to our own nickname.
    return if pmu_is_own_nick($server, $nick);

    my $away_pm=netbar_away_server_is_active($server);
    if ($away_pm) {
        return if $server->ignore_check($nick,$address // '', '',$message // '',Irssi::MSGLEVEL_MSGS());
    }
    # Keep the PM header tied to the correspondent who actually supplied this
    # line. Irssi passes address as ident@host, so the topic row can render the
    # complete nick!ident@host without a background WHOIS.
    matrix_query_hostmask_remember($server, $nick, $address)
        if defined &matrix_query_hostmask_remember;

    my $key = pmu_unread_key($server, $nick);
    # A PM arriving in the query currently displayed is already considered read.
    if (pmu_query_is_visible($server, $nick)) {
        matrix_away_private($server,$nick,$message,undef) if $away_pm;
        if (exists $unread{$key}) {
            delete $unread{$key};
            delete $matrix_pm_last_incoming{$key};
            pmu_redraw_statusbar();
        }
        return;
    }

    matrix_private_count($server) if $matrix_privacy;
    $matrix_pm_last_incoming{$key} = time();
    $matrix_pm_recent{$key} = ++$matrix_pm_sequence;
    $matrix_pm_page_offset{lc(netbar_network_name_for_server($server))} = 0;
    netbar_sidebar_reveal_pm($server, $nick);

    # Incoming PMs stay in the background. The sidebar decorates only the
    # window number with the same alert as a channel mention.
    pmu_add_unread($server, $nick);
    matrix_away_private($server,$nick,$message,$unread{$key}) if $away_pm;
    $unread{$key}->{preview} //= matrix_inbox_preview($message) if $unread{$key};

    # On some Irssi builds the automatic query is created just after the
    # message signal. Redraw once more so its final window number appears.
    Irssi::timeout_remove($pmu_final_redraw_timer)
        if defined $pmu_final_redraw_timer;
    $pmu_final_redraw_timer = Irssi::timeout_add_once(
        100,
        'pmu_final_redraw_statusbar',
        '',
    );
}

sub pmu_final_redraw_statusbar {
    undef $pmu_final_redraw_timer;
    return if $matrix_unloading;
    pmu_redraw_statusbar();
}

sub pmu_signal_own_private {
    my ($server, $message, $target, $original_target) = @_;
    return unless $server && defined($target) && length($target);

    my $focus_sent = Irssi::settings_get_bool('pm_focus_sent_messages');
    my $focus_scheduled = 0;

    # Sending a reply is an explicit acknowledgement, just like clicking the
    # Act entry or entering it with Alt-Left/Alt-Right. /MSG can accept a
    # comma-separated target list: mark every private target as read, but focus
    # only the first one and never treat a channel target as a conversation.
    for my $nick (split /,/, $target) {
        $nick =~ s/^\s+|\s+$//g;
        next if $nick eq '';
        next if eval { $server->ischannel($nick) };

        matrix_pm_note_reply($server, $nick);
        pmu_clear_query_name($server, $nick);
        if ($focus_sent && !$focus_scheduled) {
            pmu_schedule_query_focus($server, $nick);
            $focus_scheduled = 1;
        }
    }
}

# Any QUERY which is genuinely displayed in the active conversation window is
# read. This deliberately ignores how it became active: mouse, Alt navigation,
# /WINDOW, /MSG focus or another Irssi command all have the same result.
sub pmu_acknowledge_active_query {
    my ($window, $item) = @_;
    my $active_window = Irssi::active_win();
    return 0 unless $active_window;

    $window = $active_window unless $window;
    return 0 unless defined($window->{refnum})
        && defined($active_window->{refnum})
        && int($window->{refnum}) == int($active_window->{refnum});

    $item = $window->{active} unless pmu_is_query($item);
    return 0 unless pmu_is_query($item)
        && $item->{server} && defined($item->{name});
    matrix_sidebar_pm_reveal_query_entry({query => $item,
        tag => pmu_server_tag($item->{server}), nick => $item->{name}});
    return 0 unless pmu_query_is_visible($item->{server}, $item->{name});

    my $cleared = pmu_clear_query_item($item);
    pmu_remember_query_item($item);

    # Repaint even when the map was already clear. This replaces any stale
    # notification-coloured cells left by an earlier statusbar frame with %w.
    pmu_redraw_statusbar() unless $cleared;
    return 1;
}

sub pmu_signal_window_changed {
    my ($new_window, $old_window) = @_;
    pmu_acknowledge_active_query($new_window, undef);
}

sub pmu_signal_window_item_changed {
    my ($window, $item) = @_;
    pmu_acknowledge_active_query($window, $item);
}

sub pmu_signal_query_created {
    my ($query) = @_;
    return unless pmu_is_query($query);
    pmu_remember_query_item($query);
    pmu_redraw_statusbar();
}


sub pmu_signal_query_destroyed {
    my ($query) = @_;
    pmu_cancel_query_focus($query->{server}, $query->{name})
        if $query && $query->{server};
    delete $matrix_pm_last_chat{pmu_unread_key($query->{server}, $query->{name})}
        if $query && $query->{server};
    delete $matrix_pm_last_incoming{pmu_unread_key($query->{server}, $query->{name})}
        if $query && $query->{server};
    delete $matrix_pm_recent{pmu_unread_key($query->{server}, $query->{name})}
        if $query && $query->{server};
    pmu_clear_query_item($query);
    pmu_forget_query_item($query);
    matrix_query_hostmask_forget($query->{server}, $query->{name})
        if $query && defined &matrix_query_hostmask_forget;
}

sub pmu_signal_nick_changed {
    my ($server, $new_nick, $old_nick, $address) = @_;
    return unless defined $server && defined $new_nick && defined $old_nick;

    # A renamed conversation keeps its unread state below, but an old delayed
    # focus must never recreate the now-vacant nickname.
    pmu_cancel_query_focus($server, $old_nick);

    matrix_query_hostmask_nick_changed(
        $server, $new_nick, $old_nick, $address,
    ) if defined &matrix_query_hostmask_nick_changed;

    my $changed = 0;
    my $tag_key = lc(pmu_server_tag($server));
    my $last = $last_query_by_tag{$tag_key};
    if ($last) {
        my $old_last_key = pmu_query_key_from_parts(
            pmu_server_tag($server),
            $old_nick,
        );
        my $current_last_key = pmu_query_key_from_parts(
            $last->{tag},
            $last->{nick},
        );
        if ($old_last_key eq $current_last_key) {
            $last->{nick} = $new_nick;
            $changed = 1;
        }
    }

    my $old_key = pmu_unread_key($server, $old_nick);
    my $new_key = pmu_unread_key($server, $new_nick);
    if (exists $matrix_pm_recent{$old_key}) {
        my $old_recent = delete $matrix_pm_recent{$old_key};
        $matrix_pm_recent{$new_key} = $old_recent
            if !exists($matrix_pm_recent{$new_key})
                || $old_recent > $matrix_pm_recent{$new_key};
        $changed = 1;
    }
    if (exists $matrix_pm_last_chat{$old_key}) {
        my $last_chat = delete $matrix_pm_last_chat{$old_key};
        $matrix_pm_last_chat{$new_key} = $last_chat
            if !exists($matrix_pm_last_chat{$new_key})
                || $last_chat > $matrix_pm_last_chat{$new_key};
    }
    if (exists $matrix_pm_last_incoming{$old_key}) {
        my $old_last = delete $matrix_pm_last_incoming{$old_key};
        $matrix_pm_last_incoming{$new_key} = $old_last
            if !exists($matrix_pm_last_incoming{$new_key})
                || $old_last > $matrix_pm_last_incoming{$new_key};
        $changed = 1;
    }
    if (exists $unread{$old_key}) {
        my $entry = delete $unread{$old_key};
        $entry->{nick} = $new_nick;

        if (exists $unread{$new_key}) {
            $unread{$new_key}->{count} += $entry->{count};
            $unread{$new_key}->{preview} = $entry->{preview}
                if $entry->{first} < $unread{$new_key}->{first};
            $unread{$new_key}->{first} = $entry->{first}
                if $entry->{first} < $unread{$new_key}->{first};
            $unread{$new_key}->{nick} = $new_nick;
        }
        else {
            $unread{$new_key} = $entry;
        }
        $changed = 1;
    }

    pmu_redraw_statusbar() if $changed;
}

sub pmu_command_pmclear {
    my ($data, $server, $window_item) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;

    if ($data eq '' || lc($data) eq 'all' || $data eq '*') {
        my $count = scalar keys %unread;
        %unread = ();
        %matrix_pm_last_incoming = ();
        pmu_redraw_statusbar();
        Irssi::print("pm_unread: cleared $count unread conversation(s).");
        return;
    }

    my $removed = 0;

    for my $key (keys %unread) {
        my $tag = $unread{$key}->{tag};
        next unless matrix_tag_casefold($tag, $unread{$key}->{nick})
            eq matrix_tag_casefold($tag, $data);
        delete $unread{$key};
        delete $matrix_pm_last_incoming{$key};
        $removed++;
    }

    pmu_redraw_statusbar();
    Irssi::print(
        $removed
            ? "pm_unread: cleared unread state for $data."
            : "pm_unread: no unread private message from $data."
    );
}

sub pmu_command_pmunread {
    if (!%unread) {
        Irssi::print('pm_unread: no unread private messages.');
        return;
    }

    Irssi::print('pm_unread: unread private messages:');
    for my $entry (sort { $a->{first} <=> $b->{first} } values %unread) {
        my $tag = $entry->{tag} ne '' ? '@' . $entry->{tag} : '';
        Irssi::print('  ' . $entry->{nick} . $tag . ' (' . $entry->{count} . ')');
    }
}

# Diagnostic command: /pmtest [nick]
sub pmu_command_pmtest {
    my ($data, $server, $window_item) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;
    my $nick = $data ne '' ? $data : 'TestNick';

    my $active_window = Irssi::active_win();
    if (!$server && $active_window) {
        my $active_item = $active_window->{active};
        $server = $active_item->{server}
            if $active_item && $active_item->{server};
        $server = $active_window->{active_server}
            if !$server && $active_window->{active_server};
    }
    $server = eval { Irssi::active_server() } unless $server;
    if (!$server) {
        Irssi::print('pm_unread: select a network before using /pmtest.');
        return;
    }

    my $refnum_hint = defined $active_window && defined $active_window->{refnum}
        ? int($active_window->{refnum})
        : undef;

    pmu_add_unread($server, $nick, $refnum_hint);
    Irssi::print("pm_unread: test alert added for $nick.");
}

sub pmu_install_statusbar_item {
    # PM entries are rendered under each network in the sidebar. Keep the old
    # standalone item detached so reload cannot duplicate the same list.
    Irssi::command('^STATUSBAR REMOVEITEM pm_unread window');

    pmu_redraw_statusbar();
    Irssi::command('^REDRAW');
}

sub pmu_module_unload {
    Irssi::signal_remove($_, 'pmu_cancel_pending_focus') for @pmu_focus_input_signals;
    for my $binding (
        [ 'message private',     'pmu_signal_private_message' ],
        [ 'message own_private', 'pmu_signal_own_private' ],
        [ 'window changed',      'pmu_signal_window_changed' ],
        [ 'window changed automatic', 'pmu_signal_window_changed' ],
        [ 'window item changed', 'pmu_signal_window_item_changed' ],
        [ 'query created',       'pmu_signal_query_created' ],
        [ 'query destroyed',     'pmu_signal_query_destroyed' ],
        [ 'message nick',        'pmu_signal_nick_changed' ],
        [ 'server disconnected', 'pmu_signal_server_disconnected' ],
    ) {
        Irssi::signal_remove($binding->[0], $binding->[1]);
    }
    Irssi::command_unbind('pmclear',  'pmu_command_pmclear');
    Irssi::command_unbind('pmunread', 'pmu_command_pmunread');
    Irssi::command_unbind('pmtest',   'pmu_command_pmtest');

    Irssi::timeout_remove($pmu_gc_timer) if $pmu_gc_timer;
    undef $pmu_gc_timer;
    Irssi::timeout_remove($pmu_final_redraw_timer)
        if defined $pmu_final_redraw_timer;
    undef $pmu_final_redraw_timer;

    for my $pending (values %pmu_focus_timers) {
        Irssi::timeout_remove($pending->{timer}) if $pending->{timer};
    }
    %pmu_focus_timers = ();
    %last_query_by_tag = ();
    %matrix_query_hostmasks = ();

    Irssi::settings_set_bool(
        'autocreate_own_query',
        $pmu_previous_autocreate_own_query ? 1 : 0,
    );

    # The standard window bar is restored centrally during UNLOAD.
}


# Let Irssi create a QUERY when this client sends /MSG nick. The script then
# focuses only that outgoing conversation; receiving a PM never changes window.
$pmu_previous_autocreate_own_query =
    Irssi::settings_get_bool('autocreate_own_query') ? 1 : 0;
Irssi::settings_set_bool('autocreate_own_query', 1);

# Use a defined numeric format value; undef triggers an XS warning on newer Perl/Irssi builds.
Irssi::statusbar_item_register('pm_unread', 0, 'pmu_draw_pm_unread');

Irssi::signal_add_first($_, 'pmu_cancel_pending_focus') for @pmu_focus_input_signals;
Irssi::signal_add('message private',     'pmu_signal_private_message');
Irssi::signal_add('message own_private', 'pmu_signal_own_private');
Irssi::signal_add('window changed',      'pmu_signal_window_changed');
Irssi::signal_add('window changed automatic', 'pmu_signal_window_changed');
Irssi::signal_add('window item changed', 'pmu_signal_window_item_changed');
Irssi::signal_add('query created',       'pmu_signal_query_created');
Irssi::signal_add('query destroyed',     'pmu_signal_query_destroyed');
Irssi::signal_add('message nick', 'pmu_signal_nick_changed');
Irssi::signal_add('server disconnected', 'pmu_signal_server_disconnected');

Irssi::command_bind('pmclear', 'pmu_command_pmclear');
Irssi::command_bind('pmunread', 'pmu_command_pmunread');
Irssi::command_bind('pmtest', 'pmu_command_pmtest');

$pmu_gc_timer = Irssi::timeout_add(5000, 'pmu_prune_stale_entries', 0);
pmu_install_statusbar_item();

}

# ============================================================================
# prv_guard.pl
# ============================================================================
{
# -----------------------------------------------------------------------------
# Private message and CTCP rules. See the profile registry for defaults.
# Trusted masks, e.g. /set prv_guard_allow_masks BR!*@* mh!*@trusted.host
#
# Modes:
#   off    - no separate CTCP filter; ordinary MASS PM protection remains active
#   limit  - CTCP is allowed within the limits below
#   strict - default: CTCP from new nicknames without a query is blocked immediately;
#            CTCP in existing conversations is rate-limited
#   block  - blocks all CTCP except trusted masks
#
# Private /ME (CTCP ACTION) is not treated as technical CTCP.
# It passes through ordinary MASS PM protection.

# Limit technical CTCP from one sender.
# The first three within ten seconds pass; the fourth triggers a sender block.

# Four distinct CTCP senders within one second trigger a global CTCP block.

# DCC is sent as CTCP DCC. When ON, new DCC without an existing query
# is also blocked in limit mode.

# PING and VERSION are harmless diagnostic CTCP requests. In strict mode they
# may pass even without an existing QUERY, but they are still covered by the
# per-sender and MASS CTCP limits. Replies to requests explicitly sent by this
# client are allowed only from the requested nick and only for a short window.

# -----------------------------------------------------------------------------
# STATE: ordinary PMs
# -----------------------------------------------------------------------------

my %burst_events;          # tag => [{time,nick,address,sender}]
my %mass_until;            # tag => timestamp
my %mass_blocked;          # tag => number of blocked messages
my %mass_unique;           # tag => { sender => 1 }
my %mass_samples;          # tag => [nick!address, ...]
my %mass_timer;            # tag => timeout id
my %mass_unique_overflow;  # tag => identities beyond the configured cap
my %flood_query_cleanup;   # tag => connection + data-only query identities
my %flood_query_cleanup_timer; # tag => timeout id

my %sender_events;         # tag\0sender => [timestamps]
my %sender_started_new;    # tag\0sender => { nick } when cleanup is eligible
my %sender_block_until;    # tag\0sender => timestamp
my %sender_notice_until;   # tag\0sender => timestamp

# A conversation is trusted only after the user sends a private message
# while this script instance is running. Query existence alone does not grant trust.
my %trusted_queries;       # lc(tag)\0lc(nick) => 1

# -----------------------------------------------------------------------------
# STATE: CTCP
# -----------------------------------------------------------------------------

my %ctcp_events;               # tag => [{time,nick,address,sender,command,blocked}]
my %ctcp_mass_until;           # tag => timestamp
my %ctcp_mass_blocked;         # tag => number of CTCP packets blocked during MASS
my %ctcp_mass_unique;          # tag => { sender => 1 }
my %ctcp_mass_samples;         # tag => [nick!address/COMMAND, ...]
my %ctcp_mass_timer;           # tag => timeout id
my %ctcp_mass_unique_overflow; # tag => identities beyond the configured cap

my %ctcp_sender_events;        # tag\0sender => [timestamps]
my %ctcp_sender_block_until;   # tag\0sender => timestamp
my %ctcp_sender_notice_until;  # tag\0sender => timestamp
my %ctcp_expected_replies;     # lc(tag)\0lc(nick)\0COMMAND => expiry

# -----------------------------------------------------------------------------
# STATE: purge
# -----------------------------------------------------------------------------

my $purge_timer;
my $purge_state;
my $guard_gc_timer;

# -----------------------------------------------------------------------------
# HELPERS
# -----------------------------------------------------------------------------

sub guard_server_tag {
    my ($server) = @_;
    return 'unknown' unless $server;
    return $server->{tag} || $server->{chatnet} || 'unknown';
}

sub guard_sender_id {
    my ($nick, $address, $server) = @_;
    $nick    = '' unless defined $nick;
    $address = '' unless defined $address;

    # user@host is normally stable across IRC nick changes. Fall back to the nick
    # only when the server did not provide an address.
    return length($address)
        ? 'addr:' . lc($address)
        : 'nick:' . matrix_irc_casefold($server, $nick);
}


sub guard_merge_time_array {
    my ($target, $source) = @_;
    return unless ref($source) eq 'ARRAY';
    $target = [] unless ref($target) eq 'ARRAY';
    push @$target, @$source;
    my %seen;
    @$target = sort { $a <=> $b } grep { defined($_) && !$seen{"$_"}++ } @$target;
    return $target;
}

sub guard_migrate_sender_state {
    my ($server, $new_nick, $old_nick, $address) = @_;
    return unless $server;
    return if defined($address) && length($address);
    return unless defined($new_nick) && length($new_nick)
        && defined($old_nick) && length($old_nick);

    my $tag = guard_server_tag($server);
    my $old_state = guard_state_key($tag, guard_sender_id($old_nick, '', $server));
    my $new_state = guard_state_key($tag, guard_sender_id($new_nick, '', $server));
    return if $old_state eq $new_state;

    if (exists $sender_events{$old_state}) {
        $sender_events{$new_state} = guard_merge_time_array(
            $sender_events{$new_state}, delete $sender_events{$old_state}
        );
    }
    if (exists $sender_started_new{$old_state}) {
        my $candidate = delete $sender_started_new{$old_state};
        if (exists $sender_started_new{$new_state}) {
            # A protected conversation stays protected when counters merge.
            $sender_started_new{$new_state} = 0 unless $candidate;
        }
        else {
            $sender_started_new{$new_state} = $candidate;
        }
    }
    if (exists $ctcp_sender_events{$old_state}) {
        $ctcp_sender_events{$new_state} = guard_merge_time_array(
            $ctcp_sender_events{$new_state},
            delete $ctcp_sender_events{$old_state}
        );
    }

    for my $hash (
        \%sender_block_until, \%sender_notice_until,
        \%ctcp_sender_block_until, \%ctcp_sender_notice_until,
    ) {
        next unless exists $hash->{$old_state};
        my $value = delete $hash->{$old_state};
        $hash->{$new_state} = $value
            if !exists($hash->{$new_state}) || $value > $hash->{$new_state};
    }
}

sub guard_identity_cap {
    my $cap = Irssi::settings_get_int('prv_guard_identity_cap');
    $cap = 256 if !defined($cap) || $cap < 16;
    $cap = 4096 if $cap > 4096;
    return $cap;
}

sub guard_capped_identity_add {
    my ($set, $identity, $overflow_ref) = @_;
    return 0 unless ref($set) eq 'HASH' && defined($identity) && length($identity);
    return 1 if exists $set->{$identity};

    if (scalar(keys %$set) >= guard_identity_cap()) {
        $$overflow_ref++ if ref($overflow_ref) eq 'SCALAR';
        return 0;
    }

    $set->{$identity} = 1;
    return 1;
}

sub guard_state_key {
    my ($tag, $sender) = @_;
    return lc($tag) . "\0" . $sender;
}

sub guard_query_key {
    my ($server, $nick) = @_;
    my $tag = guard_server_tag($server);
    $nick = '' unless defined $nick;
    return lc($tag) . "\0" . matrix_irc_casefold($server, $nick);
}

sub guard_mark_query_trusted {
    my ($server, $nick) = @_;
    return unless $server && defined($nick) && length($nick);
    $trusted_queries{ guard_query_key($server, $nick) } = 1;
}

sub guard_query_is_trusted {
    my ($server, $nick) = @_;
    return 0 unless $server && defined($nick) && length($nick);
    return $trusted_queries{ guard_query_key($server, $nick) } ? 1 : 0;
}

sub guard_migrate_query_trust {
    my ($server, $new_nick, $old_nick) = @_;
    return 0 unless $server
        && defined($new_nick) && length($new_nick)
        && defined($old_nick) && length($old_nick);

    my $old_key = guard_query_key($server, $old_nick);
    return 0 unless delete $trusted_queries{$old_key};
    $trusted_queries{ guard_query_key($server, $new_nick) } = 1;
    return 1;
}

sub guard_revoke_query_trust {
    my ($server, $nick) = @_;
    return 0 unless $server && defined($nick) && length($nick);
    return delete($trusted_queries{ guard_query_key($server, $nick) }) ? 1 : 0;
}

sub guard_server_for_tag_key {
    my ($tag_key) = @_;
    return undef unless defined($tag_key) && length($tag_key);
    for my $server (Irssi::servers()) {
        next unless $server;
        return $server if lc(guard_server_tag($server)) eq lc($tag_key);
    }
    return undef;
}

sub guard_prune_trusted_queries {
    for my $key (keys %trusted_queries) {
        my ($tag_key, $nick) = split /\0/, $key, 2;
        my $server = guard_server_for_tag_key($tag_key);
        if (!$server || !$server->{connected}
            || !defined($nick) || !length($nick)
            || !eval { $server->query_find($nick) }) {
            delete $trusted_queries{$key};
        }
    }
}

sub guard_setting_seconds {
    my ($name) = @_;
    my $milliseconds = Irssi::settings_get_time($name);
    return $milliseconds > 0 ? $milliseconds / 1000 : 0;
}

sub guard_guard_print {
    my ($text, $network_context) = @_;
    $text = '' unless defined $text;
    $text =~ s/[\x00-\x1f\x7f-\x9f]//g;
    $text =~ s/%/%%/g;
    Irssi::print('%R[PRV-GUARD]%n ' . $text, MSGLEVEL_CLIENTNOTICE);

    if (defined($network_context) && defined &netbar_mark_status_attention) {
        netbar_mark_status_attention($network_context);
    }
}

sub guard_sender_allowed {
    my ($server, $nick, $address) = @_;

    my $masks = Irssi::settings_get_str('prv_guard_allow_masks');
    return 0 unless defined $masks && $masks =~ /\S/;

    return $server->masks_match(
        $masks,
        $nick || '',
        $address || ''
    ) ? 1 : 0;
}

sub guard_is_private_target {
    my ($server, $target) = @_;

    return 0 unless $server;
    return 0 unless defined $target && length $target;
    return 0 if $server->ischannel($target);

    # NOTICE/PRIVMSG to a channel status target, e.g. @#channel.
    my $stripped = $target;
    $stripped =~ s/^[~&@%+]+//;
    return 0 if $stripped ne $target && $server->ischannel($stripped);

    return 1;
}

sub guard_parse_event_data {
    my ($data) = @_;
    return unless defined $data;

    # Normally: "target :text". Also accept input without the colon.
    if ($data =~ /^(\S+)\s+:(.*)$/s) {
        return ($1, $2);
    }
    if ($data =~ /^(\S+)\s+(.*)$/s) {
        return ($1, $2);
    }
    return;
}

sub guard_ctcp_info {
    my ($message) = @_;
    return unless defined $message;

    # Embedded SOH in ordinary text is not CTCP. Exactly one complete frame must
    # occupy the whole IRC trailing parameter.
    return unless substr($message, 0, 1) eq "\001";

    my $delimiters = () = $message =~ /\001/g;
    return ('MALFORMED', 0)
        unless $delimiters == 2 && $message =~ /\A\001([^\001]*)\001\z/s;

    my $payload = $1;
    return ('MALFORMED', 0) unless length($payload);

    my ($command) = $payload =~ /\A([^\s]+)/;
    $command = defined($command) ? uc($command) : 'MALFORMED';
    # Match Irssi's case-insensitive "ACTION " dispatch. A tab or a bare
    # command is not an action in the native CTCP parser.
    my $pure_action = $payload =~ /\AACTION [^\001]*\z/is ? 1 : 0;

    return ($command, $pure_action);
}

sub guard_query_count_for_server {
    my ($server) = @_;
    my @queries = $server->queries();
    return scalar @queries;
}

sub guard_destroy_query_safe {
    my ($query) = @_;
    return 0 unless $query;

    # Remove the unread-PM indicator before destroying an attack QUERY. This is
    # immediate and does not depend on Irssi delivering query-destroyed signals
    # in a particular order during a large burst.
    pmu_clear_query_item($query) if defined &pmu_clear_query_item;
    pmu_forget_query_item($query) if defined &pmu_forget_query_item;

    my $ok = eval {
        $query->destroy();
        1;
    };
    return $ok ? 1 : 0;
}


# Schedule deletion only for QUERY windows which did not exist before the
# delivered part of a detected flood. A conversation becomes protected from
# cleanup immediately after the user sends a private message to that nick.
sub guard_schedule_flood_query_cleanup {
    my ($server, $nicks, $reason) = @_;
    return unless Irssi::settings_get_bool(
        'prv_guard_auto_close_flood_queries'
    );
    return unless $server && ref($nicks) eq 'ARRAY' && @$nicks;

    my $tag = guard_server_tag($server);
    my $connection = matrix_connection_identity($server);
    return unless length $connection;
    if ($flood_query_cleanup{$tag}
        && ($flood_query_cleanup{$tag}->{connection} // '') ne $connection) {
        my $old_timer = delete $flood_query_cleanup_timer{$tag};
        Irssi::timeout_remove($old_timer) if $old_timer;
        delete $flood_query_cleanup{$tag};
    }
    my $pending = ($flood_query_cleanup{$tag} ||= {
        nicks  => {},
        connection => $connection,
        reason => defined($reason) ? $reason : 'PM flood',
    });

    for my $nick (@$nicks) {
        next unless defined($nick) && length($nick);
        next if eval { $server->ischannel($nick) };
        my $query = eval { $server->query_find($nick) };
        # Bind only a query already created by the delivered prefix. A missing
        # query may have its alert cleared, but a later manual creation must not
        # inherit this cleanup. Destruction cancels the identity below.
        $pending->{nicks}->{matrix_irc_casefold($server, $nick)} ||= {
            nick => $nick, query_id => $query ? ($query->{_irssi} // '') : '',
        };
    }
    return unless keys %{ $pending->{nicks} };

    # Do not continually postpone cleanup while the attack continues. New
    # candidates join the already scheduled batch and share its fixed deadline.
    return if $flood_query_cleanup_timer{$tag};

    my $delay = Irssi::settings_get_time('prv_guard_auto_close_delay');
    $delay = 200 if !defined($delay) || $delay < 50;
    $delay = 5000 if $delay > 5000;

    $flood_query_cleanup_timer{$tag} = Irssi::timeout_add_once(
        $delay,
        \&guard_finish_flood_query_cleanup,
        $tag,
    );
}

sub guard_finish_flood_query_cleanup {
    my ($tag) = @_;
    delete $flood_query_cleanup_timer{$tag};
    my $pending = delete $flood_query_cleanup{$tag};
    return unless Irssi::settings_get_bool('prv_guard_enabled')
        && Irssi::settings_get_bool('prv_guard_auto_close_flood_queries');
    return unless $pending && ref($pending->{nicks}) eq 'HASH';

    my $server = guard_server_for_tag_key($tag);
    return unless $server && $server->{connected};
    return unless ($pending->{connection} // '') eq matrix_connection_identity($server);

    my ($closed, $cleared) = (0, 0);
    for my $candidate (values %{ $pending->{nicks} }) {
        my $nick = $candidate->{nick};
        next unless defined($nick) && length($nick);

        # A reply sent by the user between detection and cleanup makes the
        # conversation trusted and therefore immune to automatic deletion.
        next if guard_query_is_trusted($server, $nick);

        my $query = eval { $server->query_find($nick) };
        if ($query) {
            next unless length($candidate->{query_id} // '')
                && ($query->{_irssi} // '') eq $candidate->{query_id};
            $closed++ if guard_destroy_query_safe($query);
        }
        elsif (defined &pmu_clear_query_name) {
            $cleared++ if pmu_clear_query_name($server, $nick);
        }
    }

    if ($closed || $cleared) {
        my $message = "automatic cleanup after "
            . ($pending->{reason} || 'PM flood')
            . ": closed $closed new untrusted queries";
        $message .= "; cleared $cleared remaining PM alerts" if $cleared;
        $message .= ". Existing and trusted conversations were preserved.";
        guard_guard_print($message, $server);
    }
}

sub guard_new_attack_query_nicks {
    my ($events, $server) = @_;
    return () unless ref($events) eq 'ARRAY';

    my %nicks;
    for my $event (@$events) {
        next unless ref($event) eq 'HASH';
        next if $event->{had_query};
        my $nick = $event->{nick} // '';
        next unless length($nick);
        $nicks{matrix_irc_casefold($server, $nick)} = $nick;
    }
    return values %nicks;
}

# -----------------------------------------------------------------------------
# MASS PRV
# -----------------------------------------------------------------------------

sub guard_prune_burst_events {
    my ($tag, $now) = @_;

    my $window = guard_setting_seconds('prv_guard_mass_window');
    $window = 1 if $window <= 0;

    my $events = ($burst_events{$tag} ||= []);
    @$events = grep { $_->{time} >= ($now - $window) } @$events;
    return $events;
}

sub guard_remember_mass_block {
    my ($tag, $nick, $address) = @_;
    my $server = Irssi::server_find_tag($tag);

    my $sender = guard_sender_id($nick, $address, $server);
    $mass_blocked{$tag}++;

    my $overflow = $mass_unique_overflow{$tag} || 0;
    guard_capped_identity_add(
        ($mass_unique{$tag} ||= {}),
        $sender,
        \$overflow,
    );
    $mass_unique_overflow{$tag} = $overflow;

    my $samples = ($mass_samples{$tag} ||= []);
    if (@$samples < 5) {
        my $mask = ($nick || '?') . '!' . ($address || '?');
        push @$samples, $mask unless grep { $_ eq $mask } @$samples;
    }
}


# MASS PRV blocks delivery of untrusted private traffic. It may additionally
# close only new untrusted QUERY objects created by the delivered prefix of the
# detected attack. QUERY windows which existed before the burst are preserved.

sub guard_schedule_mass_finish {
    my ($tag, $milliseconds) = @_;
    $milliseconds = 100 if $milliseconds < 100;

    if (my $old = delete $mass_timer{$tag}) {
        Irssi::timeout_remove($old);
    }

    $mass_timer{$tag} = Irssi::timeout_add_once(
        $milliseconds,
        \&guard_finish_mass_lock,
        $tag
    );
}

sub guard_finish_mass_lock {
    my ($tag) = @_;
    return unless exists $mass_until{$tag};

    my $now = time();
    if ($mass_until{$tag} > $now) {
        guard_schedule_mass_finish(
            $tag,
            int(($mass_until{$tag} - $now) * 1000) + 100
        );
        return;
    }

    my $blocked = $mass_blocked{$tag} || 0;
    my $unique = scalar keys %{ $mass_unique{$tag} || {} };
    my $overflow = $mass_unique_overflow{$tag} || 0;
    my $samples = join(', ', @{ $mass_samples{$tag} || [] });

    my $summary =
        "MASS PM block on $tag ended; blocked $blocked " .
        "messages from at least $unique senders";
    $summary .= " (tracking limit reached; $overflow additional events)"
        if $overflow;
    $summary .= "; examples: $samples" if length $samples;
    guard_guard_print($summary . '.', $tag);

    delete $mass_until{$tag};
    delete $mass_blocked{$tag};
    delete $mass_unique{$tag};
    delete $mass_unique_overflow{$tag};
    delete $mass_samples{$tag};
    delete $mass_timer{$tag};
    delete $burst_events{$tag};
}

sub guard_activate_mass_lock {
    my ($server, $now, $nick, $address, $reason, $events) = @_;

    my $tag = guard_server_tag($server);
    my $block_time = guard_setting_seconds('prv_guard_mass_block_time');
    $block_time = 60 if $block_time <= 0;

    guard_remember_mass_block($tag, $nick, $address);

    # Absolute deadline: more traffic is counted but cannot perpetually extend
    # the lock. Cleanup is scheduled only once for the burst that activated it.
    return if ($mass_until{$tag} || 0) > $now;

    my @attack_queries = guard_new_attack_query_nicks($events, $server);
    guard_schedule_flood_query_cleanup(
        $server,
        \@attack_queries,
        'detected MASS PM flood',
    ) if @attack_queries;

    $mass_until{$tag} = $now + $block_time;
    guard_schedule_mass_finish($tag, int($block_time * 1000) + 100);

    my $cleanup_text = Irssi::settings_get_bool(
        'prv_guard_auto_close_flood_queries'
    )
        ? ' New untrusted queries created by this flood are closed automatically;'
        : ' Existing query windows were preserved;';

    guard_guard_print(
        "detected $reason on $tag." . $cleanup_text .
        " new untrusted private traffic is blocked for " .
        int($block_time) . " s from activation. Existing windows are preserved; trusted conversations and allowlisted senders remain available.",
        $server,
    );
}

sub guard_block_single_sender {
    my ($server, $now, $nick, $address, $query, $state) = @_;

    my $tag = guard_server_tag($server);
    my $block_time = guard_setting_seconds('prv_guard_sender_block_time');
    $block_time = 60 if $block_time <= 0;

    $sender_block_until{$state} = $now + $block_time;

    my $candidate = $sender_started_new{$state};
    if ($candidate && length($candidate->{nick} // '')
        && matrix_irc_casefold($server, $candidate->{nick}) eq matrix_irc_casefold($server, $nick)
        && ($candidate->{connection} // '') eq matrix_connection_identity($server)) {
        guard_schedule_flood_query_cleanup(
            $server,
            [ $nick ],
            'single-sender PM flood',
        );
    }

    if (($sender_notice_until{$state} || 0) <= $now) {
        my $mask = ($nick || '?') . '!' . ($address || '?');
        guard_guard_print(
            "rapid PM flood from $mask on $tag: sender blocked for " .
            int($block_time) . " s; new queries created by this flood are closed automatically; existing or trusted queries are preserved.",
            $server,
        );
        $sender_notice_until{$state} = $now + $block_time;
    }
}

sub guard_sig_own_private {
    my ($server, $message, $target, $original_target) = @_;
    return unless $server && defined($target) && length($target);

    for my $nick (split /,/, $target) {
        $nick =~ s/^\s+|\s+$//g;
        next if $nick eq '';
        next if eval { $server->ischannel($nick) };
        guard_mark_query_trusted($server, $nick);
    }
}

sub guard_sig_query_destroyed {
    my ($query) = @_;
    return unless $query && $query->{server};
    my $server = $query->{server};
    my $tag = guard_server_tag($server);
    my $folded = matrix_irc_casefold($server, $query->{name} // '');
    # Invalidate eligibility recorded BEFORE flood detection as well as any
    # scheduled cleanup. Keep rate counters: closing a query is not an unlock.
    for my $event (@{ $burst_events{$tag} || [] }) {
        $event->{had_query} = 1
            if matrix_irc_casefold($server, $event->{nick}) eq $folded;
    }
    my $prefix = lc($tag) . "\0";
    for my $state (keys %sender_started_new) {
        next unless index($state, $prefix) == 0;
        my $candidate = $sender_started_new{$state};
        $sender_started_new{$state} = 0
            if $candidate
                && matrix_irc_casefold($server, $candidate->{nick}) eq $folded;
    }
    if ($purge_state) {
        my $entry = delete $purge_state->{by_query}->{guard_query_key($server, $query->{name})};
        $entry->{cancelled} = 1 if $entry;
    }
    my $pending = $flood_query_cleanup{$tag};
    if ($pending) {
        delete $pending->{nicks}->{matrix_irc_casefold($server, $query->{name})};
        unless (keys %{ $pending->{nicks} }) {
            delete $flood_query_cleanup{$tag};
            my $timer = delete $flood_query_cleanup_timer{$tag};
            Irssi::timeout_remove($timer) if $timer;
        }
    }
    guard_revoke_query_trust($query->{server}, $query->{name} || '');
}

sub guard_sig_nick_changed {
    my ($server, $new_nick, $old_nick, $address) = @_;
    if ($server && defined($new_nick) && defined($old_nick)) {
        my $tag = guard_server_tag($server);
        my $old_folded = matrix_irc_casefold($server, $old_nick);
        for my $event (@{ $burst_events{$tag} || [] }) {
            next unless matrix_irc_casefold($server, $event->{nick}) eq $old_folded;
            $event->{nick} = $new_nick;
            $event->{sender} = guard_sender_id($new_nick, $event->{address}, $server);
        }
        my $prefix = lc($tag) . "\0";
        for my $state (keys %sender_started_new) {
            next unless index($state, $prefix) == 0;
            my $candidate = $sender_started_new{$state};
            $candidate->{nick} = $new_nick
                if $candidate
                    && matrix_irc_casefold($server, $candidate->{nick}) eq $old_folded;
        }
        if ($purge_state) {
            my $entry = delete $purge_state->{by_query}->{guard_query_key($server, $old_nick)};
            if ($entry) {
                $entry->{nick} = $new_nick;
                $purge_state->{by_query}->{guard_query_key($server, $new_nick)} = $entry;
            }
        }
        my $pending = $flood_query_cleanup{guard_server_tag($server)};
        if ($pending && ($pending->{connection} // '') eq matrix_connection_identity($server)) {
            my $candidate = delete $pending->{nicks}->{matrix_irc_casefold($server, $old_nick)};
            if ($candidate) {
                $candidate->{nick} = $new_nick;
                $pending->{nicks}->{matrix_irc_casefold($server, $new_nick)} = $candidate;
            }
        }
    }
    guard_migrate_query_trust($server, $new_nick, $old_nick);
    guard_migrate_sender_state($server, $new_nick, $old_nick, $address);
}

sub guard_sig_message_quit {
    my ($server, $nick, $address, $reason, $channels) = @_;
    guard_revoke_query_trust($server, $nick);
}

sub guard_clear_server_state {
    my ($server) = @_;
    return unless $server;

    my $tag = guard_server_tag($server);
    my $prefix = lc($tag) . "\0";

    for my $timer_hash (\%mass_timer, \%ctcp_mass_timer, \%flood_query_cleanup_timer) {
        for my $key (keys %$timer_hash) {
            next unless lc($key) eq lc($tag);
            my $timer = delete $timer_hash->{$key};
            Irssi::timeout_remove($timer) if $timer;
        }
    }

    for my $hash (\%burst_events, \%mass_until, \%mass_blocked,
                  \%mass_unique, \%mass_unique_overflow, \%mass_samples,
                  \%flood_query_cleanup,
                  \%ctcp_events, \%ctcp_mass_until, \%ctcp_mass_blocked,
                  \%ctcp_mass_unique, \%ctcp_mass_unique_overflow, \%ctcp_mass_samples) {
        for my $key (keys %$hash) {
            delete $hash->{$key} if lc($key) eq lc($tag);
        }
    }

    for my $hash (\%sender_events, \%sender_started_new,
                  \%sender_block_until, \%sender_notice_until,
                  \%ctcp_sender_events, \%ctcp_sender_block_until,
                  \%ctcp_sender_notice_until, \%ctcp_expected_replies,
                  \%trusted_queries) {
        delete $hash->{$_} for grep { index($_, $prefix) == 0 } keys %$hash;
    }
}

sub guard_sig_server_disconnected {
    my ($server) = @_;
    if ($server && $purge_state) {
        my $prefix = lc(guard_server_tag($server)) . "\0";
        for my $key (keys %{ $purge_state->{by_query} }) {
            next unless index($key, $prefix) == 0;
            my $entry = delete $purge_state->{by_query}->{$key};
            $entry->{cancelled} = 1;
        }
    }
    guard_clear_server_state($server);
}

# -----------------------------------------------------------------------------
# CTCP
# -----------------------------------------------------------------------------

sub guard_ctcp_command_is_safe {
    my ($command) = @_;
    $command = uc(defined($command) ? $command : '');
    return 0 unless Irssi::settings_get_bool('prv_guard_ctcp_allow_ping_version');
    return $command eq 'PING' || $command eq 'VERSION' ? 1 : 0;
}

sub guard_ctcp_reply_key {
    my ($server, $nick, $command) = @_;
    return '' unless $server && defined($nick) && length($nick);
    $command = uc(defined($command) ? $command : '');
    return '' unless length($command);

    return lc(guard_server_tag($server)) . "\0"
        . matrix_irc_casefold($server, $nick) . "\0" . $command;
}

sub guard_ctcp_mark_expected_reply {
    my ($server, $nick, $command) = @_;
    return unless guard_ctcp_command_is_safe($command);
    return unless $server && $server->{connected};
    return unless defined($nick) && length($nick);
    return if eval { $server->ischannel($nick) };

    my $key = guard_ctcp_reply_key($server, $nick, $command);
    return unless length($key);

    my $window = guard_setting_seconds('prv_guard_ctcp_reply_window');
    $window = 15 if $window <= 0;
    $ctcp_expected_replies{$key} = time() + $window;
}

sub guard_ctcp_consume_expected_reply {
    my ($server, $nick, $command) = @_;
    return 0 unless guard_ctcp_command_is_safe($command);

    my $key = guard_ctcp_reply_key($server, $nick, $command);
    return 0 unless length($key);

    my $expires = delete $ctcp_expected_replies{$key};
    return 0 unless defined $expires;
    return $expires >= time() ? 1 : 0;
}

sub guard_ctcp_track_targets {
    my ($server, $targets, $command) = @_;
    return unless $server && defined($targets) && length($targets);
    return unless guard_ctcp_command_is_safe($command);

    for my $nick (split /,/, $targets) {
        $nick =~ s/^\s+|\s+$//g;
        next if $nick eq '' || $nick =~ /^-/;
        guard_ctcp_mark_expected_reply($server, $nick, $command);
    }
}

sub guard_cmd_track_ping {
    my ($data, $server, $witem) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;

    my ($targets) = split /\s+/, $data, 2;
    if ((!defined($targets) || $targets eq '') && $witem
        && defined($witem->{name}) && $witem->{server}) {
        $server = $witem->{server};
        $targets = $witem->{name};
    }
    guard_ctcp_track_targets($server, $targets, 'PING');
}

sub guard_cmd_track_ver {
    my ($data, $server, $witem) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;

    my ($targets) = split /\s+/, $data, 2;
    if ((!defined($targets) || $targets eq '') && $witem
        && defined($witem->{name}) && $witem->{server}) {
        $server = $witem->{server};
        $targets = $witem->{name};
    }
    guard_ctcp_track_targets($server, $targets, 'VERSION');
}

sub guard_cmd_track_ctcp {
    my ($data, $server, $witem) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;

    my ($targets, $command) = split /\s+/, $data, 3;
    return unless defined($targets) && defined($command);
    guard_ctcp_track_targets($server, $targets, uc($command));
}

sub guard_ctcp_mode {
    my $mode = lc(Irssi::settings_get_str('prv_guard_ctcp_mode') || 'strict');
    return $mode if $mode =~ /^(?:off|limit|strict|block)$/;
    return 'strict';
}

sub guard_prune_ctcp_events {
    my ($tag, $now) = @_;

    my $window = guard_setting_seconds('prv_guard_ctcp_mass_window');
    $window = 1 if $window <= 0;

    my $events = ($ctcp_events{$tag} ||= []);
    @$events = grep { $_->{time} >= ($now - $window) } @$events;
    return $events;
}

sub guard_remember_ctcp_mass_block {
    my ($tag, $nick, $address, $command) = @_;
    my $server = Irssi::server_find_tag($tag);

    my $sender = guard_sender_id($nick, $address, $server);
    $ctcp_mass_blocked{$tag}++;

    my $overflow = $ctcp_mass_unique_overflow{$tag} || 0;
    guard_capped_identity_add(
        ($ctcp_mass_unique{$tag} ||= {}),
        $sender,
        \$overflow,
    );
    $ctcp_mass_unique_overflow{$tag} = $overflow;

    my $samples = ($ctcp_mass_samples{$tag} ||= []);
    if (@$samples < 5) {
        my $sample =
            ($nick || '?') . '!' . ($address || '?') . '/' . ($command || '?');
        push @$samples, $sample unless grep { $_ eq $sample } @$samples;
    }
}

sub guard_schedule_ctcp_mass_finish {
    my ($tag, $milliseconds) = @_;
    $milliseconds = 100 if $milliseconds < 100;

    if (my $old = delete $ctcp_mass_timer{$tag}) {
        Irssi::timeout_remove($old);
    }

    $ctcp_mass_timer{$tag} = Irssi::timeout_add_once(
        $milliseconds,
        \&guard_finish_ctcp_mass_lock,
        $tag
    );
}

sub guard_finish_ctcp_mass_lock {
    my ($tag) = @_;
    return unless exists $ctcp_mass_until{$tag};

    my $now = time();
    if ($ctcp_mass_until{$tag} > $now) {
        guard_schedule_ctcp_mass_finish(
            $tag,
            int(($ctcp_mass_until{$tag} - $now) * 1000) + 100
        );
        return;
    }

    my $blocked = $ctcp_mass_blocked{$tag} || 0;
    my $unique = scalar keys %{ $ctcp_mass_unique{$tag} || {} };
    my $overflow = $ctcp_mass_unique_overflow{$tag} || 0;
    my $samples = join(', ', @{ $ctcp_mass_samples{$tag} || [] });

    my $summary =
        "CTCP block on $tag ended; blocked $blocked packets of " .
        "CTCP from at least $unique senders";
    $summary .= " (tracking limit reached; $overflow additional events)"
        if $overflow;
    $summary .= "; examples: $samples" if length $samples;
    guard_guard_print($summary . '.', $tag);

    delete $ctcp_mass_until{$tag};
    delete $ctcp_mass_blocked{$tag};
    delete $ctcp_mass_unique{$tag};
    delete $ctcp_mass_unique_overflow{$tag};
    delete $ctcp_mass_samples{$tag};
    delete $ctcp_mass_timer{$tag};
    delete $ctcp_events{$tag};
}

sub guard_activate_ctcp_mass_lock {
    my ($server, $now, $nick, $address, $command, $events) = @_;

    my $tag = guard_server_tag($server);
    my $block_time = guard_setting_seconds('prv_guard_ctcp_mass_block_time');
    $block_time = 60 if $block_time <= 0;

    if (($ctcp_mass_until{$tag} || 0) > $now) {
        guard_remember_ctcp_mass_block($tag, $nick, $address, $command);
        return;
    }

    for my $event (@$events) {
        next unless $event->{blocked};
        guard_remember_ctcp_mass_block($tag, $event->{nick}, $event->{address},
            $event->{blocked_command});
        $ctcp_mass_blocked{$tag} += $event->{blocked} - 1;
    }

    delete $ctcp_events{$tag};
    $ctcp_mass_until{$tag} = $now + $block_time;
    guard_schedule_ctcp_mass_finish($tag, int($block_time * 1000) + 100);

    my $limit = Irssi::settings_get_int('prv_guard_ctcp_mass_limit');
    my $window = guard_setting_seconds('prv_guard_ctcp_mass_window');
    guard_guard_print(
        "MASS CTCP detected: $limit distinct senders/$window s on $tag. " .
        "Technical CTCP and CTCP replies are blocked for " .
        int($block_time) . " s from activation; further attempts do not extend the block.",
        $server,
    );
}

sub guard_block_ctcp_sender {
    my ($server, $now, $nick, $address, $command, $state) = @_;

    my $tag = guard_server_tag($server);
    my $block_time = guard_setting_seconds('prv_guard_ctcp_sender_block_time');
    $block_time = 60 if $block_time <= 0;

    $ctcp_sender_block_until{$state} = $now + $block_time;

    if (($ctcp_sender_notice_until{$state} || 0) <= $now) {
        my $mask = ($nick || '?') . '!' . ($address || '?');
        guard_guard_print(
            "CTCP $command flood from $mask on $tag: sender blocked for " .
            int($block_time) . ' s.',
            $server,
        );
        $ctcp_sender_notice_until{$state} = $now + $block_time;
    }
}

# Return 1 when CTCP should be blocked.
sub guard_should_block_ctcp {
    my ($server, $nick, $address, $message, $kind) = @_;

    my ($command, $pure_action) = guard_ctcp_info($message);
    return 0 unless defined $command;
    return 0 if $kind eq 'PRIVMSG' && $pure_action;
    return 0 if guard_sender_allowed($server, $nick, $address);

    if ($kind eq 'NOTICE'
        && guard_ctcp_consume_expected_reply($server, $nick, $command)) {
        return 0;
    }

    my $mode = guard_ctcp_mode();
    return 0 if $mode eq 'off';

    my $now = time();
    my $tag = guard_server_tag($server);
    my $sender = guard_sender_id($nick, $address, $server);
    my $state = guard_state_key($tag, $sender);
    my $trusted = guard_query_is_trusted($server, $nick);

    if (($ctcp_mass_until{$tag} || 0) > $now) {
        guard_remember_ctcp_mass_block($tag, $nick, $address, $command);
        return 1;
    }

    my $mass_limit = Irssi::settings_get_int('prv_guard_ctcp_mass_limit');
    my $events = $mass_limit > 0 ? guard_prune_ctcp_events($tag, $now) : [];
    # Count distinct identities separately from actual block decisions.
    my ($prior) = grep { $_->{sender} eq $sender } @$events;
    @$events = grep { $_->{sender} ne $sender } @$events;
    my $event = {
        time => $now, nick => $nick || '', address => $address || '',
        sender => $sender, command => $command,
        blocked => $prior ? ($prior->{blocked} || 0) : 0,
        blocked_command => $prior ? $prior->{blocked_command} : undef,
    };
    push @$events, $event;
    my $deny = sub {
        ++$event->{blocked};
        $event->{blocked_command} = $command;
        return 1;
    };
    if ($mass_limit > 0 && @$events >= $mass_limit) {
        $deny->();
        guard_activate_ctcp_mass_lock($server, $now, $nick, $address, $command, $events);
        return 1;
    }
    return $deny->() if $mode eq 'block' || ($ctcp_sender_block_until{$state} || 0) > $now;
    return $deny->() if $command eq 'DCC' && !$trusted
        && Irssi::settings_get_bool('prv_guard_ctcp_block_new_dcc');
    return $deny->() if $mode eq 'strict' && !$trusted && !guard_ctcp_command_is_safe($command);

    my $window = guard_setting_seconds('prv_guard_ctcp_sender_window');
    $window = 10 if $window <= 0;

    my $limit = Irssi::settings_get_int('prv_guard_ctcp_sender_limit');
    my $times = ($ctcp_sender_events{$state} ||= []);
    @$times = grep { $_ >= ($now - $window) } @$times;
    push @$times, $now;

    if ($limit > 0 && @$times > $limit) {
        guard_block_ctcp_sender($server, $now, $nick, $address, $command, $state);
        return $deny->();
    }

    return 0;
}

sub guard_should_block_regular_private {
    my ($server, $nick, $address, $kind) = @_;
    return 0 if guard_sender_allowed($server, $nick, $address);

    my $now = time();
    my $tag = guard_server_tag($server);
    my $sender = guard_sender_id($nick, $address, $server);
    my $state = guard_state_key($tag, $sender);
    my $query = eval { $server->query_find($nick || '') };
    my $trusted = guard_query_is_trusted($server, $nick);

    if (($mass_until{$tag} || 0) > $now && !$trusted) {
        guard_remember_mass_block($tag, $nick, $address);
        return 1;
    }

    return 1 if ($sender_block_until{$state} || 0) > $now;

    my $sender_window = guard_setting_seconds('prv_guard_sender_window');
    $sender_window = 3 if $sender_window <= 0;
    my $sender_limit = Irssi::settings_get_int('prv_guard_sender_limit');

    my $times = ($sender_events{$state} ||= []);
    @$times = grep { $_ >= ($now - $sender_window) } @$times;
    $sender_started_new{$state} = ($query || ($kind // '') eq 'NOTICE') ? 0 : { connection => matrix_connection_identity($server), nick => $nick // '' } unless @$times;
    push @$times, $now;

    if ($sender_limit > 0 && @$times >= $sender_limit) {
        guard_block_single_sender($server, $now, $nick, $address, $query, $state);
        return 1;
    }

    # Existing queries retain per-sender protection. Only private messages
    # without a query consume the new-conversation budget. NOTICE has its own burst.
    my $notice = ($kind // '') eq 'NOTICE';
    if (!$trusted && ($notice || !$query)) {
        my $events = guard_prune_burst_events($tag, $now);
        push @$events, {
            time    => $now,
            nick    => $nick || '',
            address => $address || '',
            sender    => $sender,
            kind      => $kind || 'PRIVMSG',
            had_query => ($query || $notice) ? 1 : 0,
        };

        if (!$notice && !$query) {
            my $max_queries = Irssi::settings_get_int('prv_guard_max_queries');
            if ($max_queries > 0
                && guard_query_count_for_server($server) >= $max_queries) {
                guard_activate_mass_lock(
                    $server, $now, $nick, $address,
                    "hard limit of $max_queries open queries", $events
                );
                return 1;
            }
        }

        my @burst = grep { (($_->{kind} // '') eq 'NOTICE') == $notice } @$events;
        my %unique = map { $_->{sender} => 1 } @burst;
        my $mass_limit = Irssi::settings_get_int('prv_guard_mass_limit');
        if ($mass_limit > 0 && scalar(keys %unique) >= $mass_limit) {
            my $window = guard_setting_seconds('prv_guard_mass_window');
            $window = 1 if $window <= 0;
            guard_activate_mass_lock(
                $server, $now, $nick, $address,
                scalar(keys %unique) . ($notice ? " NOTICE senders" : " new PM senders")
                    . " in $window s", \@burst
            );
            return 1;
        }
    }

    return 0;
}

# -----------------------------------------------------------------------------
# RAW PRIVMSG: CTCP and ordinary PMs
# -----------------------------------------------------------------------------

sub guard_sig_event_privmsg {
    my ($server, $data, $nick, $address) = @_;

    return unless Irssi::settings_get_bool('prv_guard_enabled');
    return unless $server;

    my ($target, $message) = guard_parse_event_data($data);
    return unless defined $target;
    return unless guard_is_private_target($server, $target);

    my ($command, $pure_action) = guard_ctcp_info($message);
    if (defined($command) && !$pure_action) {
        if (guard_ctcp_mode() ne 'off') {
            if (guard_should_block_ctcp(
                $server, $nick, $address, $message, 'PRIVMSG'
            )) {
                Irssi::signal_stop();
            }
            return;
        }
        # Dedicated CTCP filtering is off, ordinary flood accounting remains on.
    }

    if (guard_should_block_regular_private(
        $server, $nick, $address, 'PRIVMSG'
    )) {
        Irssi::signal_stop();
    }
}

# -----------------------------------------------------------------------------
# RAW NOTICE: CTCP replies
# -----------------------------------------------------------------------------

sub guard_sig_event_notice {
    my ($server, $data, $nick, $address) = @_;

    return unless Irssi::settings_get_bool('prv_guard_enabled');
    return unless $server;

    my ($target, $message) = guard_parse_event_data($data);
    return unless defined $target;
    return unless guard_is_private_target($server, $target);

    my ($command) = guard_ctcp_info($message);
    if (defined($command) && guard_ctcp_mode() ne 'off') {
        if (guard_should_block_ctcp(
            $server, $nick, $address, $message, 'NOTICE'
        )) {
            Irssi::signal_stop();
        }
        return;
    }

    if (guard_should_block_regular_private(
        $server, $nick, $address, 'NOTICE'
    )) {
        Irssi::signal_stop();
    }
}

# -----------------------------------------------------------------------------
# PURGE
# -----------------------------------------------------------------------------

sub guard_stop_purge {
    if ($purge_timer) {
        Irssi::timeout_remove($purge_timer);
        undef $purge_timer;
    }
    undef $purge_state;
}

sub guard_purge_tick {
    return guard_stop_purge() unless $purge_state;

    my $scope = $purge_state->{menu_scope};
    return guard_stop_purge() if $scope && $matrix_privacy;
    my $batch = Irssi::settings_get_int('prv_guard_purge_batch');
    $batch = 100 if $batch <= 0;

    my $list  = $purge_state->{queries};
    my $index = $purge_state->{index};
    my $total = $purge_state->{total};

    for (1 .. $batch) {
        last if $index >= $total;
        my $entry = $list->[$index++];
        next unless $entry && !$entry->{cancelled} && defined($entry->{nick});
        my $server = Irssi::server_find_tag($entry->{tag} || '');
        next unless $server && $server->{connected}
            && $entry->{connection} eq matrix_connection_identity($server);
        my $query = eval { $server->query_find($entry->{nick}) };
        next unless $query && length($entry->{query_id})
            && ($query->{_irssi} // '') eq $entry->{query_id};
        # Recheck at the point of deletion. A new line may have arrived
        # while an earlier batch was closing other conversations.
        next if $scope eq 'read' && pmu_keep_unread_query($query);
        if ($scope) {
            my $win = Irssi::active_win();
            if ($win && $win->{active} && ($win->{active}{_irssi} // '') eq $entry->{query_id}) {
                # Irssi can otherwise focus the next unread PM and clear
                # its badge automatically when the current PM disappears.
                my ($safe) = sort { $a->{refnum} <=> $b->{refnum} }
                    grep { !netbar_sidebar_is_window($_) && !pmu_is_query($_->{active}) } Irssi::windows();
                if ($safe) {
                    Irssi::command('^window goto ' . int($safe->{refnum}));
                    # The focus change can run other scripts. Re-resolve
                    # the original item and never reuse a stale reference.
                    $server = Irssi::server_find_tag($entry->{tag});
                    next unless $server && $server->{connected} && !$entry->{cancelled}
                        && $entry->{connection} eq matrix_connection_identity($server);
                    $query = eval { $server->query_find($entry->{nick}) };
                    next unless $query && ($query->{_irssi} // '') eq $entry->{query_id};
                    next if $scope eq 'read' && pmu_keep_unread_query($query);
                }
            }
        }
        $purge_state->{closed}++ if guard_destroy_query_safe($query);
    }

    $purge_state->{index} = $index;

    if ($index >= $total) {
        my $closed = $purge_state->{closed};
        guard_stop_purge();
        if ($scope) {
            netbar_schedule_refresh();
            netbar_navigation_notice("MATRIX: Closed PMs across all networks: $closed.");
        }
        else {
            guard_guard_print("emergency cleanup finished; closed $closed queries.");
        }
    }
}

sub guard_start_purge {
    my ($scope) = @_;
    $scope //= '';
    return unless $scope eq '' || $scope eq 'read' || $scope eq 'all';
    if ($scope && $purge_state) {
        return netbar_navigation_notice('MATRIX: PM cleanup already in progress.');
    }
    guard_stop_purge();

    # Store only stable identifiers. The actual QUERY is looked up again in
    # each timer tick, avoiding use-after-free when a window closes meanwhile.
    my @queries = map {
        {
            tag  => guard_server_tag($_->{server}),
            nick => $_->{name} || '',
            connection => matrix_connection_identity($_->{server}),
            query_id => $_->{_irssi} // '',
        }
    } grep { $_ && $_->{server} && defined($_->{name})
        && ($scope ne 'read' || !pmu_keep_unread_query($_)) } Irssi::queries();
    my $total = scalar @queries;

    if (!$total) {
        return netbar_navigation_notice($scope eq 'read'
            ? 'MATRIX: No read PMs to close.' : 'MATRIX: No open PMs.') if $scope;
        guard_guard_print('no open queries to close.');
        return;
    }

    $purge_state = {
        menu_scope => $scope,
        queries => \@queries,
        by_query => { map { (lc($_->{tag}) . "\0"
            . matrix_irc_casefold(Irssi::server_find_tag($_->{tag}), $_->{nick})) => $_ } @queries },
        total   => $total,
        index   => 0,
        closed  => 0,
    };

    my $delay = Irssi::settings_get_time('prv_guard_purge_delay');
    $delay = 50 if $delay < 10;

    $purge_timer = Irssi::timeout_add($delay, \&guard_purge_tick, undef);
    guard_guard_print("emergency cleanup: closing $total queries in batches...") unless $scope;
}

# -----------------------------------------------------------------------------
# PERIODIC STATE CLEANUP
# -----------------------------------------------------------------------------

# Flood counters are keyed by network and sender mask. Without periodic
# cleanup, thousands of one-off clone nicks could leave empty hash entries in
# a session running for months. This does not change blocking decisions; it
# only removes counters after their windows and block timers have expired.
sub guard_gc_state {
    my $now = time();

    my $sender_window = guard_setting_seconds('prv_guard_sender_window');
    $sender_window = 3 if $sender_window <= 0;

    my %sender_states = map { $_ => 1 } (
        keys %sender_events,
        keys %sender_started_new,
        keys %sender_block_until,
        keys %sender_notice_until,
    );
    for my $state (keys %sender_states) {
        my $times = $sender_events{$state};
        if (ref($times) eq 'ARRAY') {
            @$times = grep { $_ >= ($now - $sender_window) } @$times;
        }

        delete $sender_block_until{$state}
            if ($sender_block_until{$state} || 0) <= $now;
        delete $sender_notice_until{$state}
            if ($sender_notice_until{$state} || 0) <= $now;

        my $has_times = ref($sender_events{$state}) eq 'ARRAY'
            && @{$sender_events{$state}};
        if (!$has_times && !exists($sender_block_until{$state})) {
            delete $sender_events{$state};
            delete $sender_started_new{$state};
            delete $sender_notice_until{$state};
        }
    }

    my $ctcp_window = guard_setting_seconds('prv_guard_ctcp_sender_window');
    $ctcp_window = 10 if $ctcp_window <= 0;

    my %ctcp_states = map { $_ => 1 } (
        keys %ctcp_sender_events,
        keys %ctcp_sender_block_until,
        keys %ctcp_sender_notice_until,
    );
    for my $state (keys %ctcp_states) {
        my $times = $ctcp_sender_events{$state};
        if (ref($times) eq 'ARRAY') {
            @$times = grep { $_ >= ($now - $ctcp_window) } @$times;
        }

        delete $ctcp_sender_block_until{$state}
            if ($ctcp_sender_block_until{$state} || 0) <= $now;
        delete $ctcp_sender_notice_until{$state}
            if ($ctcp_sender_notice_until{$state} || 0) <= $now;

        my $has_times = ref($ctcp_sender_events{$state}) eq 'ARRAY'
            && @{$ctcp_sender_events{$state}};
        if (!$has_times && !exists($ctcp_sender_block_until{$state})) {
            delete $ctcp_sender_events{$state};
            delete $ctcp_sender_notice_until{$state};
        }
    }

    my $mass_window = guard_setting_seconds('prv_guard_mass_window');
    $mass_window = 1 if $mass_window <= 0;
    for my $tag (keys %burst_events) {
        my $events = $burst_events{$tag};
        next unless ref($events) eq 'ARRAY';
        @$events = grep { $_->{time} >= ($now - $mass_window) } @$events;
        delete $burst_events{$tag}
            if !@$events && ($mass_until{$tag} || 0) <= $now;
    }

    my $ctcp_mass_window = guard_setting_seconds('prv_guard_ctcp_mass_window');
    $ctcp_mass_window = 1 if $ctcp_mass_window <= 0;
    for my $tag (keys %ctcp_events) {
        my $events = $ctcp_events{$tag};
        next unless ref($events) eq 'ARRAY';
        @$events = grep { $_->{time} >= ($now - $ctcp_mass_window) } @$events;
        delete $ctcp_events{$tag}
            if !@$events && ($ctcp_mass_until{$tag} || 0) <= $now;
    }

    for my $key (keys %ctcp_expected_replies) {
        delete $ctcp_expected_replies{$key}
            if ($ctcp_expected_replies{$key} || 0) < $now;
    }

    for my $tag (keys %mass_until) {
        next if ($mass_until{$tag} || 0) > $now;
        my $timer = delete $mass_timer{$tag};
        Irssi::timeout_remove($timer) if $timer;
        guard_finish_mass_lock($tag);
    }
    for my $tag (keys %ctcp_mass_until) {
        next if ($ctcp_mass_until{$tag} || 0) > $now;
        my $timer = delete $ctcp_mass_timer{$tag};
        Irssi::timeout_remove($timer) if $timer;
        guard_finish_ctcp_mass_lock($tag);
    }

    guard_prune_trusted_queries();
}

# -----------------------------------------------------------------------------
# RESET STATE
# -----------------------------------------------------------------------------

sub guard_clear_guard_state {
    for my $timer (values %mass_timer) {
        Irssi::timeout_remove($timer) if $timer;
    }
    for my $timer (values %flood_query_cleanup_timer) {
        Irssi::timeout_remove($timer) if $timer;
    }

    %burst_events             = ();
    %mass_until               = ();
    %mass_blocked             = ();
    %mass_unique              = ();
    %mass_unique_overflow     = ();
    %mass_samples             = ();
    %mass_timer               = ();
    %flood_query_cleanup      = ();
    %flood_query_cleanup_timer = ();
    %sender_events            = ();
    %sender_started_new       = ();
    %sender_block_until       = ();
    %sender_notice_until      = ();
    guard_clear_ctcp_state();
}

sub guard_clear_ctcp_state {
    for my $timer (values %ctcp_mass_timer) {
        Irssi::timeout_remove($timer) if $timer;
    }
    %ctcp_events              = ();
    %ctcp_mass_until          = ();
    %ctcp_mass_blocked        = ();
    %ctcp_mass_unique         = ();
    %ctcp_mass_unique_overflow = ();
    %ctcp_mass_samples        = ();
    %ctcp_mass_timer          = ();
    %ctcp_sender_events       = ();
    %ctcp_sender_block_until  = ();
    %ctcp_sender_notice_until = ();
    %ctcp_expected_replies    = ();
}

# -----------------------------------------------------------------------------
# COMMANDS
# -----------------------------------------------------------------------------

# Only aggregate network-wide locks here. Individual sender tables can
# be large and need not be scanned during sidebar refreshes.
sub guard_menu_locks {
    my $now = time();
    return (scalar(grep { $_ > $now } values %mass_until),
            scalar(grep { $_ > $now } values %ctcp_mass_until));
}

sub guard_cmd_prvguard {
    my ($data, $server, $witem) = @_;

    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;
    my ($cmd, $arg) = split /\s+/, lc($data), 2;
    $cmd = 'status' unless defined $cmd && length $cmd;

    if ($cmd eq 'on') {
        matrix_setting_bool('prv_guard_enabled', 1);
        guard_guard_print('protection enabled.');
        return;
    }

    if ($cmd eq 'off') {
        matrix_setting_bool('prv_guard_enabled', 0);
        guard_clear_guard_state();
        guard_guard_print('protection disabled.');
        return;
    }

    if ($cmd eq 'unlock') {
        guard_clear_guard_state();
        guard_guard_print('blocks and counters have been reset.');
        return;
    }

    if ($cmd eq 'purge') {
        guard_start_purge();
        return;
    }

    if ($cmd eq 'ctcp') {
        if (!defined $arg || $arg eq '') {
            guard_guard_print('CTCP mode=' . guard_ctcp_mode() . '; available: off, limit, strict, block.');
            return;
        }

        if ($arg !~ /^(?:off|limit|strict|block)$/) {
            guard_guard_print('Usage: /prvguard ctcp [off|limit|strict|block]');
            return;
        }

        matrix_setting_str('prv_guard_ctcp_mode', $arg);
        guard_clear_ctcp_state();
        guard_guard_print("CTCP protection mode set to: $arg.");
        return;
    }

    if ($cmd eq 'status') {
        my $enabled = Irssi::settings_get_bool('prv_guard_enabled') ? 'ON' : 'OFF';

        my $mass_limit = Irssi::settings_get_int('prv_guard_mass_limit');
        my $mass_window = guard_setting_seconds('prv_guard_mass_window');
        my $mass_block = guard_setting_seconds('prv_guard_mass_block_time');
        my $sender_limit = Irssi::settings_get_int('prv_guard_sender_limit');
        my $sender_window = guard_setting_seconds('prv_guard_sender_window');
        my $max_queries = Irssi::settings_get_int('prv_guard_max_queries');
        my $auto_close = Irssi::settings_get_bool(
            'prv_guard_auto_close_flood_queries'
        ) ? 'ON' : 'OFF';

        my $ctcp_sender_limit = Irssi::settings_get_int('prv_guard_ctcp_sender_limit');
        my $ctcp_sender_window = guard_setting_seconds('prv_guard_ctcp_sender_window');
        my $ctcp_mass_limit = Irssi::settings_get_int('prv_guard_ctcp_mass_limit');
        my $ctcp_mass_window = guard_setting_seconds('prv_guard_ctcp_mass_window');
        my $ctcp_block = guard_setting_seconds('prv_guard_ctcp_mass_block_time');

        guard_guard_print(
            "version=$MATRIX_RELEASE; status=$enabled; PM=$mass_limit new/$mass_window s; NOTICE=$mass_limit distinct/$mass_window s; " .
            "per sender=$sender_limit/$sender_window s; PM block=$mass_block s; " .
            "max QUERY=$max_queries; auto-close flood QUERY=$auto_close; trusted queries=" . scalar(keys %trusted_queries) . "."
        );
        guard_guard_print(
            "CTCP=" . guard_ctcp_mode() . "; per sender=$ctcp_sender_limit/$ctcp_sender_window s; " .
            "MASS=$ctcp_mass_limit distinct/$ctcp_mass_window s; block=$ctcp_block s; " .
            "PING/VERSION=" .
            (Irssi::settings_get_bool('prv_guard_ctcp_allow_ping_version') ? 'ON' : 'OFF') .
            "; ACTION=/ME handled by the PM filter."
        );

        for my $tag (sort keys %mass_until) {
            my $left = int($mass_until{$tag} - time());
            $left = 0 if $left < 0;
            guard_guard_print("$tag: MASS PM block active for at least $left more s.");
        }
        for my $tag (sort keys %ctcp_mass_until) {
            my $left = int($ctcp_mass_until{$tag} - time());
            $left = 0 if $left < 0;
            guard_guard_print("$tag: MASS CTCP block active for at least $left more s.");
        }
        return;
    }

    guard_guard_print(
        'Usage: /prvguard [status|on|off|unlock|purge|ctcp off|limit|strict|block]'
    );
}

# -----------------------------------------------------------------------------
# REGISTRATION
# -----------------------------------------------------------------------------

Irssi::signal_add_first('event privmsg', \&guard_sig_event_privmsg);
Irssi::signal_add_first('event notice',  \&guard_sig_event_notice);
Irssi::signal_add('query destroyed',     \&guard_sig_query_destroyed);
Irssi::signal_add('message own_private',    \&guard_sig_own_private);
Irssi::signal_add('message irc own_action', \&guard_sig_own_private);
Irssi::signal_add('message nick',           \&guard_sig_nick_changed);
Irssi::signal_add('message quit',        \&guard_sig_message_quit);
Irssi::signal_add('server disconnected', \&guard_sig_server_disconnected);

# Observe outgoing diagnostic CTCP commands without replacing or stopping Irssi's
# native /PING, /VER and /CTCP handlers.
Irssi::signal_add_first('command ping', \&guard_cmd_track_ping);
Irssi::signal_add_first('command ver',  \&guard_cmd_track_ver);
Irssi::signal_add_first('command ctcp', \&guard_cmd_track_ctcp);

Irssi::command_bind('prvguard', \&guard_cmd_prvguard);

# A conversation becomes trusted only after you send a private message.
$guard_gc_timer = Irssi::timeout_add(60_000, \&guard_gc_state, undef);

sub guard_module_unload {
    for my $binding (
        [ 'event privmsg',       \&guard_sig_event_privmsg ],
        [ 'event notice',        \&guard_sig_event_notice ],
        [ 'query destroyed',     \&guard_sig_query_destroyed ],
        [ 'message own_private',    \&guard_sig_own_private ],
        [ 'message irc own_action', \&guard_sig_own_private ],
        [ 'message nick',           \&guard_sig_nick_changed ],
        [ 'message quit',        \&guard_sig_message_quit ],
        [ 'server disconnected', \&guard_sig_server_disconnected ],
        [ 'command ping',        \&guard_cmd_track_ping ],
        [ 'command ver',         \&guard_cmd_track_ver ],
        [ 'command ctcp',        \&guard_cmd_track_ctcp ],
    ) {
        Irssi::signal_remove($binding->[0], $binding->[1]);
    }
    Irssi::command_unbind('prvguard', \&guard_cmd_prvguard);

    Irssi::timeout_remove($guard_gc_timer) if $guard_gc_timer;
    undef $guard_gc_timer;
    guard_clear_guard_state();
    guard_stop_purge();
    %trusted_queries = ();
}

1;
}

# ============================================================================
# prv_status.pl
# ============================================================================
{
my $ITEM = 'prv_status';

# Return the number of currently open private query windows.
sub prvs_query_count {
    my @queries = Irssi::queries();
    return scalar @queries;
}

# Render the statusbar item.
sub prvs_sb_prv_status {
    my ($item, $get_size_only) = @_;

    my $count = prvs_query_count();

    # Requested compact counter: red brackets, bright label, normal-white zero
    # and a bright-white count whenever at least one QUERY is open.
    my $shown_count = $count > 0 ? '%W' . $count : '%K0';
    my $text = '%0%W %R[%WOpen PM%R] ' . $shown_count . '%W %0%W';

    $item->default_handler(
        $get_size_only,
        $text,
        '',
        1
    );
}

# Refresh the statusbar after a query is created or closed.
sub prvs_refresh_prv_status {
    Irssi::statusbar_items_redraw($ITEM);
}

# Register the statusbar item.
Irssi::statusbar_item_register(
    $ITEM,
    0,
    'prvs_sb_prv_status'
);

# Creating a query increases the count.
Irssi::signal_add(
    'query created',
    'prvs_refresh_prv_status'
);

# Closing a query with /wc decreases the count.
Irssi::signal_add(
    'query destroyed',
    'prvs_refresh_prv_status'
);

# Open PM is rendered beside each network header; remove any legacy standalone item.
Irssi::command("^statusbar removeitem $ITEM window");

prvs_refresh_prv_status();

# The window bar is restored centrally from its pre-load snapshot. Do not
# REMOVEITEM here: prv_status is normally absent and Irssi would print noise.
sub prvs_module_unload {
    Irssi::signal_remove('query created', 'prvs_refresh_prv_status');
    Irssi::signal_remove('query destroyed', 'prvs_refresh_prv_status');
}
}

# ============================================================================
# network_statusbars.pl
# ============================================================================
{
my $SCRIPT_VERSION   = '2.1.1';
my $OPER_WHO_TIMEOUT = 20_000;

# XTerm mouse state. Irssi receives ESC [ M through a key binding, followed by
# three bytes: button, column and row. Coordinates are converted to zero-based.
my $netbar_mouse_status = -1;
my @netbar_mouse_combo = (3, 0, 0);
my @netbar_mouse_previous = (3, 0, 0);
my $netbar_mouse_vt_pressed_at = 0;

# Modern terminals normally use SGR 1006: CSI < button;x;y M/m. Unlike the
# legacy three-byte VT200 sequence it does not stop at column/row 223. Keep the
# old parser as a fallback for terminals which ignore DECSET 1006.
my $netbar_mouse_sgr_status = -1;
my $netbar_mouse_sgr_buffer = '';
my @netbar_mouse_sgr_press;
my $netbar_mouse_sgr_press_time = 0;
my $netbar_mouse_drag;
my $netbar_mouse_press_target;
my $matrix_last_pin;
# One expiring, data-only click; no native line/view objects or extra timer.
my $netbar_mouse_chat_click;
my $netbar_channel_swap_undo;

# Bound geometry accepted from the PTY. Besides avoiding pathological memory
# use, this keeps the sidebar inside Irssi's own 4096-cell rendering limit.
my $MATRIX_MAX_TERMINAL_COLUMNS = 4096;
my $MATRIX_MAX_TERMINAL_ROWS    = 2048;
my $MATRIX_MAX_MATRIX_COLUMNS   = 1024;
my $MATRIX_MAX_MATRIX_ROWS      = 512;

my $netbar_mouse_timeout_tag;
my $netbar_mouse_resize_tag;
my $netbar_mouse_screen_width = 0;
my $netbar_mouse_screen_height = 0;
my $netbar_mouse_layout_width = 0;
my $netbar_mouse_layout_height = 0;
my $netbar_mouse_installed = 0;
my $netbar_mouse_tracking = 0;
my $netbar_mouse_wire_tracking = 0;
my $netbar_mouse_binding_conflict = 0;
my $netbar_mouse_pending_close_key = '';
my $netbar_mouse_pending_close_until = 0;

# Rain over the active chat pane during sidebar navigation or JOIN.
# Startup is restricted to direct terminals.
# Keyboard navigation, PM-to-PM and right-click /wc deliberately bypass it.
my $netbar_matrix_timer_tag;
my $netbar_matrix_startup_timer_tag;
my $netbar_matrix_running = 0;
my $netbar_matrix_effect;
my $netbar_matrix_pending_join;
my $netbar_matrix_target_name = '';

# Irssi owns the physical input. Only the short-lived visual overlay is
# delayed. No typed characters are stored or replayed by this module.
my $netbar_matrix_input_timer_tag;
my $netbar_matrix_input_overlay_active = 0;
my $netbar_matrix_input_escape_state = 0;
my $netbar_matrix_input_escape_prefix = '';
my $netbar_matrix_input_escape_buffer = '';
my $netbar_matrix_input_bracketed_paste = 0;
my $netbar_matrix_input_last_physical_time = 0;
my $netbar_matrix_input_burst_count = 0;
my $netbar_matrix_input_burst_started = 0;
my $netbar_matrix_input_paste_until = 0;
my $netbar_matrix_cursor_controller_active = 0;
my $netbar_matrix_cursor_apply_tag;
my $netbar_matrix_cursor_last_state = '';
my $netbar_matrix_screen_attach_watch_tag;
my $netbar_matrix_screen_attach_recover_tag;
my $netbar_matrix_screen_socket_path = '';
my $netbar_matrix_screen_attached;
my $netbar_matrix_screen_socket_change;
my $netbar_matrix_screen_observed_change;

my %last_channel_by_network;
# Last channel or QUERY actually viewed on each network. Ctrl-X uses this
# pointer to return to the same conversation when cycling between networks.
my %last_item_by_network;
my %message_activity;
# Incoming text/actions since this channel was last opened; keyed by network/name.
my %channel_unread_count;
my %nick_attention;
my %status_attention_by_network;
# Irssi emits nested focus signals before /WINDOW SERVER selects the target.
# Scope this guard to a single explicit click or network selection.
our $netbar_selecting_status;
# Internal AWAY/GAWAY command feedback and the IRC server acknowledgements it
# triggers must not look like unread Status traffic. Return reports mark their
# own network explicitly after this generic print hook has been silenced.
my $status_attention_suppression_depth = 0;
my %status_attention_quiet_until_by_network;

# Persistent mute state. Keys use the same per-network/channel identity as the
# sidebar activity maps, so #atw on IRCnet and IRCnet2 remain independent.
my (%muted_channels, %mute_candidates);
my %timed_mute_until;  # absolute deadlines, independent of permanent mutes
my %pinned_channels;
my %collapsed_networks;  # This view choice lasts only for the current connection.

# One in-memory mention journal per connected server while that server is AWAY.
# It intentionally is not written to disk. A sender classified as spam loses all
# stored message bodies immediately; the return report then contains only one
# spam summary line for that sender.
my %away_mention_sessions;

# Only AWAY states created by the idle timer are owned by the automation. Manual
# /away and /gaway states are deliberately not stored here and are never removed
# when the user later speaks on a channel.
my %auto_away_servers;
my (%matrix_away_pending, %matrix_away_confirmed);
my @matrix_away_events = qw(305 306 263 421 461 481);
my $auto_away_timer_tag;
my $auto_away_interval_seen;
my $last_channel_activity_at = time();

my $refresh_timer;
my $force_layout = 1;

# Global IRC-operator cache. Lowercase WHO 0 o is used; local +O users are not
# queried with /wii. JOIN bursts are debounced, so a massjoin never creates
# one WHO/WHOIS request per user.
my %oper_nicks_by_tag;
my %oper_who_collect;
my %oper_who_active;
# WHO 352 has no request mask. Correlate it with the FIFO of WHO commands
# actually sent, including native channel sync, /WHO and other scripts.
my %oper_who_wire_queue;
my %oper_who_wire_desynced;
my %oper_who_last_sent;
my $oper_who_sending_identity = '';

my %oper_who_timeout_tag;
my %oper_join_timer_tag;
my %oper_backoff_until;
my %oper_failures;
my $oper_periodic_timer_tag;
my $oper_period_seconds;
my %oper_channel_cache;
my %oper_membership_generation; # server tag => generation

my $SIDEBAR_MIN_CONVERSATION_WIDTH = 21;
my $SIDEBAR_DIVIDER_WIDTH = 1;
my $CHANNEL_PREFIX_LENGTH = 5;

# Native left-hand MATRIX split retained as the default layout.
my $SIDEBAR_NAME = 'MATRIX-SIDEBAR';
my $netbar_width_override;
my $netbar_sidebar_last_content_refnum = 0;
my $netbar_sidebar_layout_ready = 0;
my $netbar_sidebar_focus_timer;
my $netbar_sidebar_normalise_timer;
my $netbar_sidebar_recovery_timer;
my $netbar_sidebar_recovery_network = '';
my $netbar_sidebar_shutting_down = 0;
my $netbar_sidebar_last_signature = '';
# Cache text only. Line wrappers borrow native storage and must never survive
# a callback: /SCROLLBACK CLEAR, pruning or another script can free that storage.
my @netbar_sidebar_buffer_raw;
my @netbar_sidebar_buffer_text;
my $netbar_sidebar_buffer_width = -1;
my $netbar_sidebar_buffer_height = -1;
my $netbar_sidebar_owner_id = '';
my $sidebar_failed_width = 0;
my $netbar_sidebar_warned = 0;
my $netbar_sidebar_width_request = '';
my $netbar_sidebar_auto_width = 0;
my $netbar_sidebar_width_dirty = 1;
my $netbar_sidebar_width_timer;
my $netbar_sidebar_width_attempts = 0;
my $netbar_sidebar_measuring = 0;
my $netbar_sidebar_theme_applied_refnum = 0;
my $netbar_sidebar_chrome_ready = 0;
my $netbar_native_ui_restored = 0;
# Mirror the setting only while applying chrome; settings remain authoritative.
my $netbar_keep_native_identity = 0;
my $netbar_sidebar_observed_width = -1;
my $netbar_sidebar_observed_height = -1;
my $netbar_sidebar_autostick_saved = 0;
my $netbar_sidebar_autostick_owned = 0;
my @netbar_sidebar_mouse_rows;
my $netbar_sidebar_mouse_width = -1;
my $netbar_sidebar_mouse_height = -1;

# Sidebar mode deliberately owns the only split layout: the technical panel is
# fixed on the left and every ordinary Irssi window is selected in the right
# pane.  Irssi's default autostick_split_windows associates newly created
# channel windows with whichever split was active at creation time.  After a
# /PART that stale association could later put a conversation over the panel.
# Temporarily use non-sticky ordinary windows while sidebar mode is active and
# restore the user's setting when the sidebar is removed or the script unloads.
sub netbar_sidebar_disable_autostick {
    return unless length $netbar_sidebar_owner_id;
    if (!$netbar_sidebar_autostick_owned) {
        $netbar_sidebar_autostick_saved =
            Irssi::settings_get_bool('autostick_split_windows') ? 1 : 0;
        $netbar_sidebar_autostick_owned = 1;
    }
    if (Irssi::settings_get_bool('autostick_split_windows')) {
        $netbar_sidebar_autostick_saved = 1 unless $matrix_bindings_suspended;
        Irssi::settings_set_bool('autostick_split_windows', 0);
    }
}

sub netbar_sidebar_restore_autostick {
    return unless $netbar_sidebar_autostick_owned;
    $netbar_sidebar_autostick_saved = 1 if Irssi::settings_get_bool('autostick_split_windows');
    Irssi::settings_set_bool(
        'autostick_split_windows',
        $netbar_sidebar_autostick_saved ? 1 : 0,
    );
    $netbar_sidebar_autostick_owned = 0;
}


sub matrix_stop_number_timer {
    matrix_cancel_paint('numbers');
    Irssi::timeout_remove($matrix_number_timer) if defined $matrix_number_timer;
    undef $matrix_number_timer;
    $matrix_alert_bright = 1;
}

sub netbar_sidebar_forget_buffer {
    my ($rebuilding) = @_;
    matrix_stop_number_timer() unless $rebuilding;
    @netbar_sidebar_buffer_raw = ();
    @netbar_sidebar_buffer_text = ();
    $netbar_sidebar_buffer_width = -1;
    $netbar_sidebar_buffer_height = -1;
}

sub netbar_sidebar_release_renamed {
    return if !length($netbar_sidebar_owner_id) || $netbar_sidebar_layout_guard;
    # The usual case only needs the named window and its ownership id.
    # A renamed or missing panel still takes the full recovery path.
    return if netbar_sidebar_window();
    my ($old) = grep { ($_->{_irssi} // '') eq $netbar_sidebar_owner_id } Irssi::windows();
    return if !$old || lc($old->{name} // '') eq lc($SIDEBAR_NAME);
    my $back = Irssi::active_win();
    my $id = $netbar_sidebar_owner_id;
    $netbar_sidebar_layout_guard = 1;
    Irssi::command('^window goto ' . int($old->{refnum}));
    for my $arg ('theme -delete','immortal off','hidelevel NONE','stick off') {
        my $active = Irssi::active_win();
        last unless $active && ($active->{_irssi} // '') eq $id;
        Irssi::command('^window ' . $arg);
    }
    Irssi::command('^window goto ' . int($back->{refnum})) if $back;
    $netbar_sidebar_owner_id = '';
    $netbar_sidebar_layout_ready = 0;
    $netbar_sidebar_layout_guard = 0;
    netbar_sidebar_forget_buffer();
    netbar_sidebar_restore_autostick();
    Irssi::print('MATRIX: renamed panel retained as a user window.');
}

sub netbar_sidebar_is_window {
    my ($w) = @_;
    return 0 unless $w && length($netbar_sidebar_owner_id);
    return ($w->{_irssi} // '') eq $netbar_sidebar_owner_id
        && lc($w->{name} // '') eq lc($SIDEBAR_NAME) ? 1 : 0;
}

sub netbar_sidebar_window {
    return undef unless length $netbar_sidebar_owner_id;
    my $w = eval { Irssi::window_find_name($SIDEBAR_NAME) };
    return netbar_sidebar_is_window($w) ? $w : undef;
}

sub matrix_window_members {
    my ($win) = @_;
    return undef unless $win && $win->{_irssi};
    my @items;
    return undef unless eval { @items = $win->items(); 1 };
    return undef if $win->{active} && !@items;
    return undef if grep { !$_ || !$_->{_irssi} } @items;
    return [sort map { $_->{_irssi} } @items];
}

sub netbar_sidebar_empty {
    my $win = netbar_sidebar_window() or return 0;
    my $members = matrix_window_members($win);
    return $members && !@$members && !$win->{active};
}
sub netbar_sidebar_select_owned {
    my $w = netbar_sidebar_window() or return 0;
    Irssi::command('^window goto ' . int($w->{refnum}));
    return netbar_sidebar_is_window(Irssi::active_win());
}

sub netbar_sidebar_content_window {
    # The user's currently active content window is authoritative. A remembered
    # refnum is only a fallback while the technical sidebar itself temporarily
    # owns focus. Preferring the old refnum here made delayed layout timers jump
    # back to a channel window which Irssi had already left after /PART.
    my $active = Irssi::active_win();
    if ($active && !netbar_sidebar_is_window($active)) {
        $netbar_sidebar_last_content_refnum = int($active->{refnum} // 0);
        return $active;
    }

    if ($netbar_sidebar_last_content_refnum) {
        my $remembered = eval {
            Irssi::window_find_refnum($netbar_sidebar_last_content_refnum)
        };
        return $remembered if $remembered && !netbar_sidebar_is_window($remembered);
    }

    my $status = eval { Irssi::window_find_refnum(1) };
    return $status if $status && !netbar_sidebar_is_window($status);

    for my $window (Irssi::windows()) {
        next unless $window && !netbar_sidebar_is_window($window);
        return $window;
    }
    return undef;
}

sub netbar_sidebar_prepare_black_theme {
    return 1 if $netbar_sidebar_theme_ready;

    my $irssi_dir = eval { Irssi::get_irssi_dir() };
    $irssi_dir = ($ENV{HOME} || '.') . '/.irssi'
        unless defined($irssi_dir) && length($irssi_dir);

    if (!-d $irssi_dir) {
        mkdir $irssi_dir or return 0;
    }

    my $name = 'matrix_sidebar_black_v2';
    my $path = $irssi_dir . '/' . $name . '.theme';
    my $body = <<'THEME';
matrix_sidebar_owner = "matrix_sidebar_black_v2";
default_color = "-1";
info_eol = "false";
replaces = { "[]=" = "%K$*%n"; };
abstracts = {
  window_border = "%0%w";
  sb_matrix_sidebar_topic_bar_bg = "%0%w";
  sb_matrix_sidebar_blue_separator_bar_bg = "%0%w";
  sb_background = "%0%w";
  sb_window_bg = "%0%w";
  sb_window_inact_bg = "%0%w";
  sb_default_bg = "%0%w";
  sb_prompt_bg = "%0%w";
  sb_topic_bg = "%0%w";
};
THEME
    if (sysopen(my $out, $path, O_WRONLY | O_CREAT | O_EXCL | $MATRIX_O_NOFOLLOW, 0600)) {
        my $ok = print {$out} $body;
        return 0 unless close($out) && $ok;
    }
    else {
        # Irssi can append its formats section on /SAVE. Check the entire
        # owned header even on a later load. Never replace an existing file.
        my @st = lstat($path);
        return 0 unless @st && !-l _ && -f _ && $st[4] == $< && $st[3] == 1
            && $st[7] >= length($body);
        sysopen(my $in, $path, O_RDONLY | O_NONBLOCK | $MATRIX_O_NOFOLLOW) or return 0;
        my @opened = stat($in);
        return 0 unless @opened && $opened[0] == $st[0] && $opened[1] == $st[1];
        my $text = '';
        my $n = sysread($in, $text, length($body) + 64);
        close $in;
        return 0 unless defined($n) && $text =~ /\A\Q$body\E(?:\z|\s*formats\s*=\s*\{)/;
    }
    $netbar_sidebar_theme_name = $name;
    $netbar_sidebar_theme_ready = 1;
    return 1;
}

sub netbar_sidebar_apply_black_theme {
    my ($sidebar, $content) = @_;
    return unless $sidebar && defined($sidebar->{refnum});
    my $sidebar_ref = int($sidebar->{refnum});
    return if $netbar_sidebar_theme_applied_refnum == $sidebar_ref;
    return unless netbar_sidebar_prepare_black_theme();

    $content ||= netbar_sidebar_content_window();
    $netbar_sidebar_layout_guard = 1;
    Irssi::command('^window goto ' . $sidebar_ref);
    Irssi::command('^window theme ' . $netbar_sidebar_theme_name);
    $netbar_sidebar_theme_applied_refnum = $sidebar_ref;
    if ($content && defined($content->{refnum})) {
        Irssi::command('^window goto ' . int($content->{refnum}));
    }
    $netbar_sidebar_layout_guard = 0;
}

# Keep the technical sidebar away from the ordinary low window numbers.  When
# the script starts before /CONNECT, Status is window 1 and the freshly created
# hidden sidebar would otherwise consume window 2.  The first real channel
# would then incorrectly begin at 3/#channel.  A sticky window number in this
# reserved high range leaves refnum 2 available for the first channel and is
# not affected by windows_auto_renumber.
sub netbar_sidebar_reserve_refnum {
    my ($sidebar) = @_;
    return 0 unless $sidebar && defined($sidebar->{refnum});

    my %used = map {
        defined($_->{refnum}) ? (int($_->{refnum}) => 1) : ()
    } Irssi::windows();

    my $current_ref = int($sidebar->{refnum});
    return $current_ref if $current_ref >= 900 && $current_ref <= 999;

    for my $candidate (reverse 900 .. 999) {
        next if $used{$candidate};
        return $current_ref unless netbar_sidebar_select_owned();
        Irssi::command('^window number -sticky ' . $candidate);

        my $renumbered = netbar_sidebar_window();
        return int($renumbered->{refnum})
            if $renumbered && defined($renumbered->{refnum});
        last;
    }

    return $current_ref;
}

sub netbar_sidebar_create_window {
    my $sidebar = netbar_sidebar_window();
    return $sidebar if $sidebar;
    return undef if $netbar_sidebar_layout_guard || length $netbar_sidebar_owner_id;
    # A name alone never confers ownership, even if a saved layout used it.
    return undef if Irssi::window_find_name($SIDEBAR_NAME);
    my $content = netbar_sidebar_content_window();
    return undef unless $content && $content->{_irssi};
    my @old = Irssi::windows();
    return undef if grep { !$_->{_irssi} } @old;
    my %before = map { $_->{_irssi} => 1 } @old;
    my $content_id = $content->{_irssi};
    $netbar_sidebar_layout_guard = 1;
    my $ok = eval {
        Irssi::command('^window new hidden');
        my @new = grep { $_->{_irssi} && !$before{$_->{_irssi}} } Irssi::windows();
        die "ambiguous new window" unless @new == 1 && defined $new[0]{refnum};
        my $id = $new[0]{_irssi};
        Irssi::command('^window goto ' . int($new[0]{refnum}));
        my $active = Irssi::active_win();
        die "window changed" unless $active && ($active->{_irssi} // '') eq $id
            && !length($active->{name} // '') && !$active->{active}
            && !Irssi::window_find_name($SIDEBAR_NAME);
        Irssi::command('^window name ' . $SIDEBAR_NAME);
        my $named = Irssi::window_find_name($SIDEBAR_NAME);
        die "name not assigned" unless $named && ($named->{_irssi} // '') eq $id;
        $netbar_sidebar_owner_id = $id;
        netbar_sidebar_forget_buffer();
        netbar_sidebar_reserve_refnum($named);
        for my $arg ('immortal on', 'level NONE', 'hidelevel ALL', 'log off') {
            die "lost sidebar focus" unless netbar_sidebar_is_window(Irssi::active_win());
            Irssi::command('^window ' . $arg);
        }
        1;
    };
    $netbar_sidebar_layout_guard = 0;
    my ($back) = grep { ($_->{_irssi} // '') eq $content_id } Irssi::windows();
    if ($back) {
        $netbar_sidebar_last_content_refnum = int($back->{refnum});
        my $current = Irssi::active_win();
        Irssi::command('^window goto ' . $netbar_sidebar_last_content_refnum)
            unless $current && ($current->{_irssi} // '') eq $content_id;
    }
    unless ($ok) {
        netbar_sidebar_teardown(1) if netbar_sidebar_window();
        return undef;
    }
    my $created = netbar_sidebar_window();
    netbar_sidebar_apply_black_theme($created, $back) if $created && $back;
    return $created;
}

sub netbar_sidebar_apply_chrome {
    return if $matrix_unloading;
    return unless Irssi::settings_get_bool('network_statusbars_enabled');
    return if $netbar_sidebar_chrome_ready;

    matrix_with_frozen_refresh(sub {
    $netbar_keep_native_identity =
        Irssi::settings_get_bool('network_statusbars_replace_standard') ? 0 : 1;

    # Disable historical MATRIX rows before building the clock-only footer.
    # Force cleanup on every chrome rebuild: /RELOAD may reintroduce saved
    # historical bars even after this process cleaned them once at startup.
    matrix_disable_legacy_statusbars(1);

    # The native window/window_inact bars are replaced while MATRIX is loaded.
    # Only the black clock, separator spacing and the prompt remain below the
    # conversation. UNLOAD resets the native Irssi bars atomically.
    for my $bar ($netbar_keep_native_identity ? () : qw(window window_inact)) {
        for my $item (qw(
            barstart barend time user window window_empty lag act more
            matrix_dark_fill matrix_sidebar_clock matrix_sidebar_clock_pm
            matrix_sidebar_act_overflow pm_unread prv_status
        )) {
            Irssi::command('^statusbar removeitem ' . $item . ' ' . $bar);
        }
        Irssi::command('^statusbar modify -disable ' . $bar);
    }

    for my $bar (qw(topic)) {
        Irssi::command('^statusbar modify -disable ' . $bar);
    }

    # Topic only above the active conversation split, never above the sidebar.
    my $topic_bar = 'matrix_sidebar_topic_bar';
    Irssi::command(
        '^statusbar add -disable -type window -placement top '
        . '-position 0 -visible active ' . $topic_bar
    );
    for my $item (qw(
        barstart barend topic topic_empty matrix_sidebar_topic matrix_dark_fill
    )) {
        Irssi::command('^statusbar removeitem ' . $item . ' ' . $topic_bar);
    }
    Irssi::command(
        '^statusbar additem -alignment left -priority 1000 '
        . 'matrix_sidebar_topic ' . $topic_bar
    );
    Irssi::command(
        '^statusbar modify -nodisable -type window -placement top '
        . '-position 0 -visible active ' . $topic_bar
    );

    # One fully black row between topic and public chat. Keeping it as a real
    # window statusbar makes the separation stable across resize and reload.
    my $topic_gap_bar = 'matrix_sidebar_topic_gap_bar';
    Irssi::command(
        '^statusbar add -disable -type window -placement top '
        . '-position 1 -visible active ' . $topic_gap_bar
    );
    for my $item (qw(
        barstart barend topic topic_empty time user window window_empty lag act more
        matrix_sidebar_topic matrix_dark_fill matrix_sidebar_blank_row
        matrix_sidebar_blue_separator pm_unread prv_status
    )) {
        Irssi::command(
            '^statusbar removeitem ' . $item . ' ' . $topic_gap_bar
        );
    }
    Irssi::command(
        '^statusbar additem -alignment left -priority 1000 '
        . 'matrix_sidebar_blank_row ' . $topic_gap_bar
    );
    Irssi::command(
        '^statusbar modify -nodisable -type window -placement top '
        . '-position 1 -visible active ' . $topic_gap_bar
    );

    # Retire the historical pre-Act gap bar.
    my $clock_bar = 'matrix_sidebar_act_gap_bar';
    Irssi::command('^statusbar add -disable ' . $clock_bar);
    for my $item (qw(
        barstart barend time user window window_empty lag act more
        matrix_sidebar_clock matrix_sidebar_clock_pm
        matrix_sidebar_act_overflow matrix_dark_fill pm_unread prv_status
    )) {
        Irssi::command('^statusbar removeitem ' . $item . ' ' . $clock_bar);
    }
    Irssi::command('^statusbar modify -disable ' . $clock_bar);

    # One blank row above and below the context line, also after /RELOAD.
    my $chat_top_gap_bar = 'matrix_sidebar_chat_top_gap_bar';
    Irssi::command(
        '^statusbar add -disable -type window -placement bottom '
        . '-position 95 -visible active ' . $chat_top_gap_bar
    );
    for my $item (qw(
        barstart barend time user window window_empty lag act more input
        matrix_prompt_context matrix_sidebar_clock matrix_sidebar_clock_pm
        matrix_sidebar_act_overflow matrix_dark_fill matrix_sidebar_blank_row
        matrix_sidebar_blue_separator pm_unread prv_status
    )) {
        Irssi::command('^statusbar removeitem ' . $item . ' ' . $chat_top_gap_bar);
    }
    Irssi::command(
        '^statusbar additem -alignment left -priority 1000 '
        . 'matrix_sidebar_blank_row ' . $chat_top_gap_bar
    );
    Irssi::command(
        '^statusbar modify -nodisable -type window -placement bottom '
        . '-position 95 -visible active ' . $chat_top_gap_bar
    );

    my $blue_bar = 'matrix_sidebar_blue_separator_bar';
    Irssi::command(
        '^statusbar add -disable -type window -placement bottom '
        . '-position 96 -visible active ' . $blue_bar
    );
    for my $item (qw(
        barstart barend time user window window_empty lag act more input
        matrix_prompt_context matrix_sidebar_clock matrix_sidebar_clock_pm
        matrix_sidebar_act_overflow matrix_dark_fill matrix_sidebar_blank_row
        matrix_sidebar_blue_separator pm_unread prv_status
    )) {
        Irssi::command('^statusbar removeitem ' . $item . ' ' . $blue_bar);
    }
    Irssi::command(
        '^statusbar additem -alignment left -priority 1000 '
        . 'matrix_sidebar_blue_separator ' . $blue_bar
    );
    Irssi::command(
        '^statusbar modify -nodisable -type window -placement bottom '
        . '-position 96 -visible active ' . $blue_bar
    );

    # Row 97 is the matching lower blank row before the clock.
    my $chat_gap_bar = 'matrix_sidebar_chat_gap_bar';
    Irssi::command(
        '^statusbar add -disable -type window -placement bottom '
        . '-position 97 -visible active ' . $chat_gap_bar
    );
    for my $item (qw(
        barstart barend time user window window_empty lag act more input
        matrix_prompt_context matrix_sidebar_clock matrix_sidebar_clock_pm
        matrix_sidebar_act_overflow matrix_dark_fill matrix_sidebar_blank_row
        matrix_sidebar_blue_separator pm_unread prv_status
    )) {
        Irssi::command(
            '^statusbar removeitem ' . $item . ' ' . $chat_gap_bar
        );
    }
    Irssi::command(
        '^statusbar additem -alignment left -priority 1000 '
        . 'matrix_sidebar_blank_row ' . $chat_gap_bar
    );
    Irssi::command(
        '^statusbar modify -nodisable -type window -placement bottom '
        . '-position 97 -visible active ' . $chat_gap_bar
    );

    # The clock has its own black row. Neither former Act bar is enabled.
    my $clock_only_bar = 'matrix_clock_bar';
    Irssi::command('^statusbar add -disable -type window -placement bottom '
        . '-position 98 -visible active ' . $clock_only_bar);
    for my $item (qw(barstart barend time user window window_empty lag act more
            matrix_sidebar_clock matrix_sidebar_clock_pm matrix_sidebar_act_overflow
            matrix_sidebar_context matrix_dark_fill pm_unread prv_status)) {
        Irssi::command('^statusbar removeitem ' . $item . ' ' . $clock_only_bar);
    }
    Irssi::command('^statusbar additem -alignment left -priority 1000 '
        . 'matrix_sidebar_clock ' . $clock_only_bar);
    Irssi::command('^statusbar additem -alignment left -after matrix_sidebar_clock '
        . '-priority 0 matrix_dark_fill ' . $clock_only_bar);
    Irssi::command('^statusbar modify -nodisable -type window -placement bottom '
        . '-position 98 -visible active ' . $clock_only_bar);

    # Row 100 is the real input line, visible only in the active split. Focus
    # restoration keeps that split on the conversation side.
    Irssi::command(
        '^statusbar modify -nodisable -type window -placement bottom '
        . '-position 100 -visible active prompt'
    );
    matrix_apply_dynamic_prompt();

    Irssi::statusbar_items_redraw('matrix_sidebar_topic');
    matrix_redraw_bottom_rows_now(1);
    matrix_restore_saved_statusbars(qw(window window_inact))
        if $netbar_keep_native_identity;
    $netbar_sidebar_chrome_ready = 1;
    });
}

sub netbar_sidebar_reapply_chrome {
    $netbar_sidebar_chrome_ready = 0;
    netbar_sidebar_apply_chrome();
}

sub netbar_sidebar_restore_chrome {
    $netbar_sidebar_chrome_ready = 0;
    # ADD -disable is idempotent and safe even if a bar does not yet exist.
    # Also remove every historical MATRIX row so a reload cannot resurrect an
    # Act-only bar from an older release.
    matrix_disable_owned_statusbars();
}

sub netbar_sidebar_measure_width {
    # Build the one-column sidebar against a generous virtual width and measure
    # the longest rendered row. The split ends two blank cells after that row,
    # followed by the one-cell divider. Recalculate from the channels which are
    # currently present: joining a long name may grow the split, while closing
    # that channel must allow it to return to its normal minimum width.
    return $netbar_sidebar_auto_width if $netbar_sidebar_measuring;
    return $netbar_sidebar_auto_width
        if !$netbar_sidebar_width_dirty && $netbar_sidebar_auto_width > 0;

    $netbar_sidebar_width_dirty = 0;
    $netbar_sidebar_measuring = 1;
    my $saved_override = $netbar_width_override;
    $netbar_width_override = 200;
    my @rows;
    local $matrix_measure_pm_width = 0;
    my $ok = eval { @rows = netbar_build_layout_rows(); 1 };
    my $error = $@;
    $netbar_width_override = $saved_override;
    $netbar_sidebar_measuring = 0;
    unless ($ok) {
        $netbar_sidebar_width_dirty = 1;
        die $error;
    }

    my $longest_channel = 0;
    my $longest_header  = 0;
    for my $row (@rows) {
        next unless $row;
        my $key = $row->{key} // '';
        my $length = int($row->{plain_length} // 0);
        if ($key =~ /\0(?:channels|query)\0/) {
            $length = $row->{width_requirement} if defined($row->{width_requirement});
            $longest_channel = $length if $length > $longest_channel;
        }
        elsif ($key =~ /\0(?:header|status)$/) {
            $longest_header = $length if $length > $longest_header;
        }
    }

    # matrix_pm_page_data just visited every query, including hidden pages.
    # Retain only the largest width. Avoid a second enumeration and sort.
    my $pm_width = $CHANNEL_PREFIX_LENGTH + 2 + $matrix_measure_pm_width;
    $longest_channel = $pm_width if $matrix_measure_pm_width && $pm_width > $longest_channel;

    # Channel display data reserves mode/operator space for every open channel,
    # so this value remains stable while navigating. It changes only when the
    # actual set of rows changes (for example after JOIN or channel close).
    my $longest = $longest_channel > $longest_header ? $longest_channel : $longest_header;
    my $measured = $longest + 3; # two blanks + invisible split divider
    $measured = 24 if $measured < 24;
    $measured = 80 if $measured > 80;

    $netbar_sidebar_auto_width = $measured;
    return $netbar_sidebar_auto_width;
}

sub netbar_sidebar_desired_width {
    my ($initial_width) = @_;
    my $automatic = Irssi::settings_get_bool(
        'network_statusbars_sidebar_auto_width'
    );
    my $width;
    if ($automatic) {
        $width = netbar_sidebar_measure_width();
    }
    else {
        $width = Irssi::settings_get_int('network_statusbars_sidebar_width');
        $width = 34 if $width < 20;
        $width = 80 if $width > 80;
    }

    # A long channel can request up to 80 columns, but Irssi cannot honour that
    # when the terminal would leave too little room for the conversation pane.
    # Previously the watchdog compared the impossible request with Irssi's
    # clamped split once per second and retriggered SIZE/GROW forever. Derive the
    # real terminal width from the two visible panes (or from the unsplit
    # content window during initial creation) and cap the request before the
    # first resize. Normal terminals keep the exact historical width.
    my $content = netbar_sidebar_content_window();
    my $sidebar = netbar_sidebar_window();
    my $terminal_width = $initial_width // 0;

    if ($netbar_sidebar_layout_ready
        && $sidebar && $content
        && defined($sidebar->{refnum}) && defined($content->{refnum})
        && int($sidebar->{refnum}) != int($content->{refnum})) {
        my $sidebar_width = int($sidebar->{width} // 0);
        my $content_width = int($content->{width} // 0);
        if ($sidebar_width > 0 && $content_width > 0) {
            $terminal_width = $sidebar_width + $content_width
                + $SIDEBAR_DIVIDER_WIDTH;
        }
    }

    if ($terminal_width <= 0 && $content) {
        $terminal_width = int($content->{width} // 0);
    }

    if ($terminal_width > 0) {
        my $maximum = $terminal_width
            - $SIDEBAR_MIN_CONVERSATION_WIDTH
            - $SIDEBAR_DIVIDER_WIDTH;

        # Extremely small terminals cannot accommodate both normal minimums.
        # In that case use a stable half-width split instead of requesting an
        # impossible size on every watchdog tick.
        if ($maximum < 20) {
            $maximum = int(($terminal_width - $SIDEBAR_DIVIDER_WIDTH) / 2);
            $maximum = 1 if $maximum < 1;
        }
        $width = $maximum if $width > $maximum;
    }

    return $width;
}

sub netbar_sidebar_cancel_width_timer {
    if (defined $netbar_sidebar_width_timer) {
        Irssi::timeout_remove($netbar_sidebar_width_timer);
        $netbar_sidebar_width_timer = undef;
    }
}

sub netbar_sidebar_resize_restore_window {
    my ($fallback) = @_;

    # Width changes are performed by briefly activating the technical sidebar.
    # Restore the window which is active *now*, not an older remembered refnum.
    # This matters after /PART: Irssi may already have moved to another window,
    # while the parted channel window can still exist as an empty container.
    my $active = Irssi::active_win();
    if ($active
        && !netbar_sidebar_is_window($active)
        && defined($active->{refnum})) {
        return $active;
    }

    return $fallback
        if $fallback
        && !netbar_sidebar_is_window($fallback)
        && defined($fallback->{refnum});

    return netbar_sidebar_content_window();
}

# Read the current split after Irssi has balanced it. A one-column change
# (e.g. an unread counter reaching 10) also needs a real correction. Bound
# retries for an unchanged split even if GOTO causes another redraw.
sub netbar_sidebar_pending_width {
    my ($sidebar, $content) = @_;
    my $actual = int($sidebar->{width} // 0);
    my $desired = netbar_sidebar_desired_width();
    if ($actual == $desired) {
        $netbar_sidebar_width_request = '';
        return;
    }
    my $key = join(':', $actual, $desired, int($content->{width} // 0));
    if ($key ne $netbar_sidebar_width_request) {
        $netbar_sidebar_width_request = $key;
        $netbar_sidebar_width_attempts = 0;
    }
    return if $netbar_sidebar_width_attempts >= 4;
    return ($actual, $desired);
}

sub netbar_sidebar_set_split_width {
    my ($actual, $desired) = @_;
    # Use the measured delta. SIZE -right may leave a split unchanged on
    # Irssi 1.4.5, while GROW/SHRINK -right accepts even a single column.
    if ($actual > 0) {
        my $delta = $actual - $desired;
        if ($delta > 0) {
            Irssi::command('^window shrink -right ' . $delta);
        }
        elsif ($delta < 0) {
            Irssi::command('^window grow -right ' . (-$delta));
        }
    }
    else {
        Irssi::command('^window size -right ' . $desired);
    }
}

sub netbar_sidebar_recheck_width {
    $netbar_sidebar_width_timer = undef;
    return if $netbar_matrix_running;

    return unless netbar_sidebar_fits();
    my $sidebar = netbar_sidebar_window();
    my $content = netbar_sidebar_content_window();
    my $restore = netbar_sidebar_resize_restore_window($content);
    return unless $sidebar && $restore;
    return unless defined($sidebar->{refnum}) && defined($restore->{refnum});

    return unless $content && $netbar_sidebar_layout_ready;
    my ($actual, $desired) = netbar_sidebar_pending_width($sidebar, $content);
    return unless defined $desired;

    ++$netbar_sidebar_width_attempts;
    $netbar_sidebar_layout_guard = 1;
    Irssi::command('^window goto ' . int($sidebar->{refnum}));

    netbar_sidebar_set_split_width($actual, $desired);

    Irssi::command('^window goto ' . int($restore->{refnum}));
    $netbar_sidebar_layout_guard = 0;
    $netbar_sidebar_last_content_refnum = int($restore->{refnum});
    $netbar_sidebar_last_signature = '';

    if ($netbar_sidebar_width_attempts < 4 && !defined $netbar_sidebar_width_timer) {
        $netbar_sidebar_width_timer = Irssi::timeout_add_once(
            120,
            'netbar_sidebar_recheck_width',
            '',
        );
    }
}

sub netbar_sidebar_schedule_width_recheck {
    # Do not keep postponing this correction while rapid redraw/layout signals
    # arrive. The old cancel-and-restart loop could starve the timer and leave
    # Irssi's initial 50/50 split on screen indefinitely.
    return if defined $netbar_sidebar_width_timer;
    $netbar_sidebar_width_timer = Irssi::timeout_add_once(
        80,
        'netbar_sidebar_recheck_width',
        '',
    );
}

sub netbar_sidebar_enforce_width {
    return if $netbar_matrix_running;
    return if $netbar_sidebar_layout_guard || !$netbar_sidebar_layout_ready;
    return if defined $netbar_sidebar_width_timer;
    my $sidebar = netbar_sidebar_window();
    my $content = netbar_sidebar_content_window();
    return unless $sidebar && $content;

    # Refresh and the watchdog only request a check. Never switch focus from
    # the render path: the resulting window-change event schedules a refresh.
    my (undef, $desired) = netbar_sidebar_pending_width($sidebar, $content);
    netbar_sidebar_schedule_width_recheck() if defined $desired;
}

sub netbar_sidebar_resize_watchdog {
    return if $netbar_sidebar_layout_guard;

    return unless netbar_sidebar_fits();
    my $sidebar = netbar_sidebar_window();
    unless ($sidebar) {
        return unless Irssi::settings_get_bool('network_statusbars_enabled');
        my $win = Irssi::active_win();
        my $w = $win ? int($win->{width} // 0) : 0;
        if ($w != $netbar_sidebar_observed_width) {
            $netbar_sidebar_observed_width = $w;
            $sidebar_failed_width = 0 if $w != $sidebar_failed_width;
            netbar_schedule_refresh();
        }
        return;
    }

    my $width  = int($sidebar->{width}  // 0);
    my $height = int($sidebar->{height} // 0);
    my $dimensions_changed =
        $width != $netbar_sidebar_observed_width
        || $height != $netbar_sidebar_observed_height;

    $netbar_sidebar_observed_width  = $width;
    $netbar_sidebar_observed_height = $height;

    netbar_sidebar_enforce_width();

    if ($dimensions_changed) {
        $netbar_sidebar_last_signature = '';
        netbar_schedule_refresh();
    }
}

sub netbar_sidebar_fits {
    my $buf = '';
    return 1 unless ioctl(STDOUT, 0x5413, $buf);
    my (undef, $columns) = unpack('S4', $buf);
    return 1 unless $columns;
    return 1 if $columns >= 20 + $SIDEBAR_MIN_CONVERSATION_WIDTH + $SIDEBAR_DIVIDER_WIDTH;
    netbar_sidebar_teardown(1) if !$netbar_sidebar_layout_guard && netbar_sidebar_window();
    $netbar_sidebar_observed_width = $columns;
    return 0;
}

sub netbar_sidebar_ensure_layout {
    my ($requested_content, $restored_width) = @_;
    return 0 if $netbar_sidebar_shutting_down;

    my $content = $requested_content;
    $content = undef if $content && netbar_sidebar_is_window($content);
    $content ||= netbar_sidebar_content_window();
    return 0 if $netbar_sidebar_layout_guard;
    netbar_sidebar_release_renamed();
    if (netbar_sidebar_window() && !netbar_sidebar_empty()) {
        netbar_sidebar_teardown(1);
        return 0;
    }
    return 0 unless netbar_sidebar_fits();
    my $available = $restored_width // int($content ? ($content->{width} // 0) : 0);
    if (!$netbar_sidebar_layout_ready && !netbar_sidebar_window()) {
        return 0 if $available < 20 + $SIDEBAR_MIN_CONVERSATION_WIDTH + $SIDEBAR_DIVIDER_WIDTH
            || $available == $sidebar_failed_width;
    }
    my $sidebar = netbar_sidebar_create_window();
    unless ($content && $sidebar && defined($content->{refnum}) && defined($sidebar->{refnum})) {
        netbar_sidebar_restore_autostick();
        return 0;
    }
    netbar_sidebar_disable_autostick();

    if (!$netbar_sidebar_layout_ready) {
        my $content_ref = int($content->{refnum});
        my $sidebar_ref = int($sidebar->{refnum});
        my $width = netbar_sidebar_desired_width($available);

        $netbar_sidebar_layout_guard = 1;

        unless (netbar_sidebar_select_owned()) {
            $netbar_sidebar_layout_guard = 0;
            netbar_sidebar_restore_autostick();
            return 0;
        }
        Irssi::command('^window stick on');
        Irssi::command('^window show -right ' . $content_ref);
        my $shown = netbar_sidebar_window();
        my $right = Irssi::window_find_refnum($content_ref);
        if (!$shown || !$right || !$shown->{width} || !$right->{width}
            || $shown->{width} + $right->{width} + $SIDEBAR_DIVIDER_WIDTH > $available
                && $shown->{width} >= $available && $right->{width} >= $available) {
            $sidebar_failed_width = $available;
            Irssi::command('^window goto ' . $content_ref);
            $netbar_sidebar_layout_guard = 0;
            netbar_sidebar_teardown(1);
            return 0;
        }
        $sidebar_failed_width = 0;
        Irssi::command('^window goto ' . $sidebar_ref);
        # SHOW has sized the right pane, but the left view can still
        # report the unsplit width until the next Irssi redraw.
        my $left = $available - int($right->{width}) - $SIDEBAR_DIVIDER_WIDTH;
        netbar_sidebar_set_split_width($left, $width);
        Irssi::command('^window goto ' . $content_ref);

        $netbar_sidebar_last_content_refnum = $content_ref;
        $netbar_sidebar_layout_ready = 1;
        $netbar_sidebar_layout_guard = 0;
        $netbar_sidebar_last_signature = '';
    }

    netbar_sidebar_apply_black_theme($sidebar, $content);
    netbar_sidebar_enforce_width();
    netbar_sidebar_apply_chrome();
    return 1;
}

sub netbar_sidebar_normalise_layout {
    $netbar_sidebar_normalise_timer = undef;
    return if $netbar_sidebar_shutting_down;

    my $sidebar = netbar_sidebar_window();
    my $content = netbar_sidebar_content_window();
    return unless $sidebar && $content;
    return unless defined($sidebar->{refnum}) && defined($content->{refnum});

    netbar_sidebar_disable_autostick();
    $netbar_sidebar_layout_guard = 1;
    Irssi::command('^window goto ' . int($content->{refnum}));
    $netbar_sidebar_layout_guard = 0;
    $netbar_sidebar_last_content_refnum = int($content->{refnum});
    $netbar_sidebar_last_signature = '';
    netbar_schedule_refresh();
}

sub netbar_sidebar_schedule_normalise {
    return if $netbar_sidebar_shutting_down;
    return if defined $netbar_sidebar_normalise_timer;
    $netbar_sidebar_normalise_timer = Irssi::timeout_add_once(
        80,
        'netbar_sidebar_normalise_layout',
        '',
    );
}

sub netbar_sidebar_recovery_content_window {
    my ($wanted_network) = @_;

    my $active = Irssi::active_win();

    my @candidates;
    for my $channel (Irssi::channels()) {
        next unless $channel && $channel->{joined} && $channel->{server};
        my $network = netbar_network_name_for_server($channel->{server});
        my $window = eval { $channel->window() };
        next unless $window && defined($window->{refnum});
        next if netbar_sidebar_is_window($window);
        push @candidates, {
            window  => $window,
            network => $network,
            refnum  => int($window->{refnum}),
        };
    }

    @candidates = sort {
        my $a_same = length($wanted_network)
            && lc($a->{network}) eq lc($wanted_network) ? 0 : 1;
        my $b_same = length($wanted_network)
            && lc($b->{network}) eq lc($wanted_network) ? 0 : 1;
        $a_same <=> $b_same || $a->{refnum} <=> $b->{refnum};
    } @candidates;
    # After closing the active channel, prefer another joined channel from the
    # same network over the temporary Status/sidebar focus selected by Irssi.
    if (@candidates && length($wanted_network)
        && lc($candidates[0]->{network}) eq lc($wanted_network)) {
        return $candidates[0]->{window};
    }

    return $active if $active && !netbar_sidebar_is_window($active);
    return $candidates[0]->{window} if @candidates;

    my $status = eval { Irssi::window_find_refnum(1) };
    return $status if $status && !netbar_sidebar_is_window($status);

    for my $window (Irssi::windows()) {
        next unless $window && !netbar_sidebar_is_window($window);
        return $window;
    }
    return undef;
}

sub netbar_sidebar_recover_layout {
    $netbar_sidebar_recovery_timer = undef;
    return if $netbar_sidebar_shutting_down;

    my $content = netbar_sidebar_recovery_content_window(
        $netbar_sidebar_recovery_network,
    );
    return unless $content && defined($content->{refnum});

    my $content_ref = int($content->{refnum});

    # Do not GOTO the fallback before rebuilding.  If its old sticky group is
    # the left split, doing so replaces the sidebar and recreates the exact
    # two-conversation-pane bug this recovery is meant to prevent.
    $netbar_sidebar_last_content_refnum = $content_ref;
    $netbar_sidebar_layout_ready = 0;
    $netbar_sidebar_width_request = '';
    $netbar_sidebar_last_signature = '';
    netbar_sidebar_forget_buffer();

    netbar_sidebar_ensure_layout($content);
    $netbar_sidebar_recovery_network = '';
    netbar_schedule_refresh();
}

sub netbar_sidebar_schedule_recovery {
    return if $netbar_sidebar_shutting_down;
    return if defined $netbar_sidebar_recovery_timer;
    $netbar_sidebar_recovery_timer = Irssi::timeout_add_once(
        30,
        'netbar_sidebar_recover_layout',
        '',
    );
}

sub netbar_sidebar_restore_focus {
    $netbar_sidebar_focus_timer = undef;
    my $content = netbar_sidebar_content_window();
    return unless $content && defined($content->{refnum});

    $netbar_sidebar_layout_guard = 1;
    Irssi::command('^window goto ' . int($content->{refnum}));
    $netbar_sidebar_layout_guard = 0;
}

sub netbar_sidebar_schedule_focus_restore {
    return if defined $netbar_sidebar_focus_timer;
    $netbar_sidebar_focus_timer = Irssi::timeout_add_once(
        10,
        'netbar_sidebar_restore_focus',
        '',
    );
}

sub netbar_sidebar_teardown {
    undef $netbar_mouse_drag;
    netbar_sidebar_release_renamed();
    my ($close_window) = @_;
    my @sidebars = grep { netbar_sidebar_is_window($_) } Irssi::windows();
    my $content = netbar_sidebar_content_window();

    $netbar_sidebar_layout_guard = 1;
    for my $sidebar (@sidebars) {
        next unless $sidebar && defined($sidebar->{refnum});
        my $sidebar_ref = int($sidebar->{refnum});
        next unless netbar_sidebar_select_owned();
        Irssi::command('^window theme -delete');
        next unless netbar_sidebar_is_window(Irssi::active_win());
        Irssi::command('^window immortal off');
        my $owned = netbar_sidebar_window() or next;
        if (!netbar_sidebar_empty()) {
            # Treat a populated panel as a user window, including its history.
            for my $arg ('hidelevel NONE', 'stick off', 'name -delete') {
                last unless netbar_sidebar_is_window(Irssi::active_win());
                Irssi::command('^window ' . $arg);
            }
            $netbar_sidebar_owner_id = '';
            Irssi::print('MATRIX: occupied panel retained as a conversation window.');
        }
        elsif ($close_window) {
            # Closing the focused split lets Irssi activate a hidden query
            # and mark it read. Return to the visible conversation first.
            if ($matrix_unloading && $content && defined $content->{refnum}) {
                my $live = Irssi::window_find_refnum(int($content->{refnum}));
                if ($live && $live->{_irssi} && $live->{_irssi} == $content->{_irssi}) {
                    Irssi::command('^window goto ' . int($live->{refnum}));
                    $owned = netbar_sidebar_window() or next;
                    next unless netbar_sidebar_empty();
                }
            }
            Irssi::command('^window close ' . int($owned->{refnum}));
        }
        else {
            Irssi::command('^window hide ' . $sidebar_ref);
        }
    }
    if ($content && defined($content->{refnum})) {
        Irssi::command('^window goto ' . int($content->{refnum}));
    }
    $netbar_sidebar_layout_guard = 0;

    $netbar_sidebar_layout_ready = 0;
    if ($close_window) {
        $netbar_sidebar_owner_id = '';
    }
    $netbar_sidebar_last_signature = '';
    netbar_sidebar_forget_buffer();
    $netbar_sidebar_width_request = '';
    $netbar_sidebar_auto_width = 0 if $close_window;
    $netbar_sidebar_theme_applied_refnum = 0;
    $netbar_sidebar_chrome_ready = 0;
    $netbar_sidebar_observed_width = -1;
    $netbar_sidebar_observed_height = -1;
    @netbar_sidebar_mouse_rows = ();
    $netbar_sidebar_mouse_width = -1;
    $netbar_sidebar_mouse_height = -1;
    $netbar_mouse_layout_width = $netbar_mouse_layout_height = 0;
    netbar_sidebar_cancel_width_timer();
    if (defined $netbar_sidebar_normalise_timer) {
        Irssi::timeout_remove($netbar_sidebar_normalise_timer);
        $netbar_sidebar_normalise_timer = undef;
    }
    if (defined $netbar_sidebar_recovery_timer) {
        Irssi::timeout_remove($netbar_sidebar_recovery_timer);
        $netbar_sidebar_recovery_timer = undef;
    }
    netbar_sidebar_restore_chrome();
    netbar_sidebar_restore_autostick();
    netbar_mouse_sync_tracking() if defined &netbar_mouse_sync_tracking;
}

sub netbar_sidebar_overflow_row {
    my ($direction, $count) = @_;
    $count = int($count // 0);
    my $plain = ' ' . $direction . ' ' . $count;
    my $text = '%0%W %K' . $direction . ' %w' . $count;
    return {
        key          => '__sidebar_overflow__',
        text         => $text,
        plain_length => matrix_text_width($plain),
        mouse_kind   => 'overflow',
        mouse_direction => $direction eq '^' ? 'up' : 'down',
        mouse_x_start   => 0,
    };
}

my $netbar_sidebar_reveal_key = '';
my $netbar_sidebar_manual_start;
my $netbar_sidebar_view_start = 0;
my $netbar_sidebar_view_total = 0;
my $netbar_sidebar_view_capacity = 0;
my $netbar_sidebar_view_context = '';

sub netbar_sidebar_reveal_pm {
    my ($server, $nick) = @_;
    my $tag = lc(netbar_server_tag($server));
    $netbar_sidebar_reveal_key = $collapsed_networks{$tag}
        ? $tag . "\0header" : $tag . "\0query\0" . matrix_irc_casefold($server, $nick);
    undef $netbar_sidebar_manual_start;
}

sub netbar_sidebar_follow_active {
    $netbar_sidebar_reveal_key = '';
    undef $netbar_sidebar_manual_start;
    netbar_schedule_refresh();
}

sub netbar_sidebar_scroll_rows {
    my ($direction) = @_;
    return if $netbar_sidebar_view_total <= $netbar_sidebar_view_capacity;
    my $max = $netbar_sidebar_view_total - ($netbar_sidebar_view_capacity - 3);
    $max = $netbar_sidebar_view_total - 1 if $max >= $netbar_sidebar_view_total;
    my $step = $netbar_sidebar_view_capacity - 3;
    $step = 1 if $step < 1;
    $step = 3 if $step > 3;
    my $start = $netbar_sidebar_view_start + ($direction < 0 ? -$step : $step);
    $start = 0 if $start < 0;
    $start = $max if $start > $max;
    $netbar_sidebar_reveal_key = '';
    $netbar_sidebar_manual_start = $start;
    netbar_schedule_refresh();
}

sub netbar_sidebar_visible_rows {
    my ($rows_ref, $capacity) = @_;
    my @rows = @$rows_ref;
    $netbar_sidebar_view_total = scalar @rows;
    $netbar_sidebar_view_capacity = $capacity;
    my $context = matrix_active_prompt_signature();
    if ($context ne $netbar_sidebar_view_context) {
        $netbar_sidebar_view_context = $context;
        $netbar_sidebar_reveal_key = '';
        undef $netbar_sidebar_manual_start;
    }
    if (@rows <= $capacity) {
        $netbar_sidebar_view_start = 0;
        undef $netbar_sidebar_manual_start;
        return @rows;
    }
    return () if $capacity <= 0;
    my $focus = 0;
    for my $index (0 .. $#rows) {
        if ($rows[$index]->{selected}) {
            $focus = $index;
            last;
        }
    }
    if (length $netbar_sidebar_reveal_key) {
        for my $index (0 .. $#rows) {
            if (($rows[$index]->{key} // '') eq $netbar_sidebar_reveal_key) {
                $focus = $index;
                last;
            }
        }
    }
    if ($capacity < 4) {
        my $index = $netbar_sidebar_manual_start // $focus;
        $index = 0 if $index < 0;
        $index = $#rows if $index > $#rows;
        $netbar_sidebar_view_start = $index;
        my @slice = ($rows[$index]);
        unshift @slice, netbar_sidebar_overflow_row('^', $index)
            if $index && ($capacity == 3 || ($capacity == 2 && $index == $#rows));
        push @slice, netbar_sidebar_overflow_row('v', $#rows - $index)
            if $index < $#rows && @slice < $capacity;
        return @slice;
    }
    my $slots = $capacity - 3;
    my $start = defined($netbar_sidebar_manual_start)
        ? $netbar_sidebar_manual_start : $focus - int($slots / 2);
    $start = 0 if $start < 0;
    $start = @rows - $slots if $start > @rows - $slots;
    $netbar_sidebar_view_start = $start;
    my @visible;
    push @visible, netbar_sidebar_overflow_row('^', $start) if $start > 0;

    # A clipped network block retains its own header. A plain nr/nick must
    # never appear beneath the wrong network merely because the panel scrolled.
    my $network = $rows[$start]->{section_network};
    if (defined($network) && ($rows[$start]->{mouse_kind} // '') ne 'network') {
        my ($header) = grep {
            ($_->{mouse_kind} // '') eq 'network'
                && ($_->{section_network} // '') eq $network
        } @rows;
        push @visible, { %$header, key => '__sticky__' . $header->{key} } if $header;
    }
    my $available = $capacity - @visible;
    $available-- if @rows - $start > $available;
    my $end = $start + $available - 1;
    $end = $#rows if $end > $#rows;
    push @visible, @rows[$start .. $end];
    push @visible, netbar_sidebar_overflow_row('v', @rows - $end - 1)
        if $end < $#rows;
    return @visible;
}

sub matrix_controls_text {
    my ($slots) = @_;
    # Palette 59 is neutral grey (#5f5f5f). Use dark grey on ANSI terminals.
    my $dim = $matrix_has_palette ? '%X27' : '%K';
    return join(' ', map {
        $_ eq ' ' ? ' ' : (/[PMH]/ ? '%G' : $dim) . uc($_)
    } split //, $slots);
}

sub netbar_sidebar_row_text {
    my ($row, $width) = @_;
    return '%0%W' unless $row;

    my $inner_width = $width - 1; # final cell is the vertical divider
    # Reserve one blank before P. control_x is zero-based like the mouse.
    $inner_width = $row->{control_x} - 1 if defined $row->{control_x};
    $inner_width = 1 if $inner_width < 1;
    my $plain_length = int($row->{plain_length} // 0);
    my $text = $row->{text} // '%0%W';

    # A sidebar row must always occupy exactly one terminal row. In particular,
    # an AWAY reason can be longer than the width used to build the click map.
    # If such text wraps physically, every channel below it gets a wrong mouse
    # Y coordinate. Clip the formatted string without cutting Irssi %X colour
    # controls, then pad it to the divider as usual.
    if ($plain_length > $inner_width) {
        $text = netbar_format_truncate_cells($text, $inner_width);
        $plain_length = $inner_width;
    }
    my $padding = $inner_width - $plain_length;
    $padding = 0 if $padding < 0;

    # Keep folded alerts and the current saved profile green in every theme.
    if ($matrix_style ne 'classic' && !$row->{collapsed} && !$row->{fixed_green}) {
        my $accent = matrix_accent();
        $text =~ s/(%%)|%G/defined($1) ? $1 : $accent/ge;
    }
    if (defined $row->{control_x}) {
        $text .= '%0%W' . (' ' x ($padding + 1)) . matrix_controls_text($row->{controls});
        $padding = $width - 1 - $row->{control_x} - 5;
        $padding = 0 if $padding < 0;
    }
    return $text . '%0%W'
        . (' ' x $padding)
        . '%0%k│%n';
}

# Clip by displayed cells. A literal %% uses one cell, a palette colour
# such as %X1p uses none and must survive clipping as a single token.
sub netbar_format_truncate_cells {
    my ($formatted, $cells) = @_;
    $formatted = matrix_decode_valid_utf8($formatted // '');
    $cells = int($cells // 0);
    return '' if $cells <= 0;

    my $result = '';
    my $used = 0;
    my @characters = split //, $formatted;
    for (my $index = 0; $index < @characters; $index++) {
        my $character = $characters[$index];
        if ($character eq '%' && $index + 1 < @characters) {
            my $control = $characters[++$index];
            if ($control eq '%') {
                last if $used >= $cells;
                $used++;
            }
            elsif ($control eq 'X' && $index + 2 < @characters
                    && $characters[$index + 1] =~ /[0-9]/
                    && $characters[$index + 2] =~ /[0-9a-z]/) {
                $control .= $characters[$index + 1] . $characters[$index + 2];
                $index += 2;
            }
            $result .= '%' . $control;
            next;
        }

        my $width = matrix_text_width($character);
        $width = 0 if $width < 0;
        last if $used + $width > $cells;
        $result .= $character;
        $used += $width;
    }
    return $result . (' ' x ($cells - $used));
}

# Resolve lines from the current view, bounded by the expected panel size.
# Returned wrappers are temporary and are never stored in module state.
sub netbar_sidebar_live_lines {
    my ($view, $height) = @_;
    return unless $view && $height > 0;
    my @lines;
    my $line = $view->get_lines();
    while ($line && @lines <= $height + 1) {
        push @lines, $line;
        $line = $line->next();
    }
    return unless @lines == $height + 1 && !$line;
    return \@lines;
}

sub netbar_sidebar_buffer_ready {
    my ($width, $height) = @_;
    return 0 unless $netbar_sidebar_buffer_width == $width;
    return 0 unless $netbar_sidebar_buffer_height == $height;
    return 0 unless @netbar_sidebar_buffer_text == $height;
    return 0 unless @netbar_sidebar_buffer_raw == $height + 1;
    my $sidebar = netbar_sidebar_window();
    return 0 unless $sidebar;
    my $lines = netbar_sidebar_live_lines($sidebar->view(), $height);
    return 0 unless $lines;
    for my $i (0 .. $#$lines) {
        return 0 unless $lines->[$i]->get_text(Irssi::COLORING_RAW())
            eq $netbar_sidebar_buffer_raw[$i];
    }
    return 1;
}

sub netbar_sidebar_buffer_watch {
    return if $matrix_unloading || $netbar_sidebar_shutting_down;
    return unless Irssi::settings_get_bool('network_statusbars_enabled');
    return unless $netbar_sidebar_buffer_height > 0;
    netbar_schedule_refresh() unless netbar_sidebar_buffer_ready(
        $netbar_sidebar_buffer_width, $netbar_sidebar_buffer_height,
    );
}

sub netbar_sidebar_rebuild_buffer {
    my ($sidebar, $view, $texts_ref, $width, $height, $menu_batch) = @_;
    return 0 unless $sidebar && $view;
    # A verified, same-size menu swap can keep the anchor and footer.
    # Clearing the entire view would also send a blank panel to Screen.
    my $keep_footer = $menu_batch && $netbar_sidebar_buffer_width == $width
        && $netbar_sidebar_buffer_height == $height
        && $netbar_sidebar_buffer_text[-1] eq $texts_ref->[-1];
    if ($keep_footer) {
        for my $i (1 .. $height - 1) {
            return 0 unless netbar_sidebar_empty();
            my $line = netbar_sidebar_line_at($view, 1) or return 0;
            return 0 unless $line->get_text(Irssi::COLORING_RAW())
                eq $netbar_sidebar_buffer_raw[$i];
            $view->remove_line($line);
        }
    }
    else {
        netbar_sidebar_forget_buffer(1); # keep the colour phase during a resize
        return 0 unless netbar_sidebar_empty();
        $view->remove_all_lines();
        $sidebar->print('%0%W', Irssi::MSGLEVEL_NEVER());
    }
    if ($menu_batch) {
        my $last = $#$texts_ref - ($keep_footer ? 1 : 0);
        for my $i (reverse 0 .. $last) {
            return 0 unless netbar_sidebar_empty();
            my $anchor = $view->get_lines() or return 0;
            $sidebar->print_after($anchor, Irssi::MSGLEVEL_NEVER(), $texts_ref->[$i]);
        }
    }
    else {
        for my $text (@$texts_ref) {
            $sidebar->print($text, Irssi::MSGLEVEL_NEVER());
        }
    }
    my $lines = netbar_sidebar_live_lines($view, $height);
    return 0 unless $lines;
    @netbar_sidebar_buffer_raw = map {
        $_->get_text(Irssi::COLORING_RAW())
    } @$lines;
    @netbar_sidebar_buffer_text = @$texts_ref;
    $netbar_sidebar_buffer_width = $width;
    $netbar_sidebar_buffer_height = $height;
    $view->redraw() unless $keep_footer;
    return 1;
}

# Resolve a row only for the next operation. Irssi can invalidate line
# wrappers on removal, so no reference is used across two buffer edits.
sub netbar_sidebar_line_at {
    my ($view, $position) = @_;
    my $line = $view->get_lines();
    for (1 .. $position) {
        return unless $line;
        $line = $line->next();
    }
    return $line;
}

sub netbar_sidebar_patch_buffer {
    my ($sidebar, $view, $texts_ref, $menu_change) = @_;
    return 0 unless $sidebar && $view;
    my $height = scalar @$texts_ref;
    for (my $index = 0; $index < $height; ++$index) {
        my $new_text = $texts_ref->[$index];
        next if defined($netbar_sidebar_buffer_text[$index])
            && $netbar_sidebar_buffer_text[$index] eq $new_text;
        if ($menu_change) {
            my $end = $index + 1;
            ++$end while $end < $height
                && $netbar_sidebar_buffer_text[$end] ne $texts_ref->[$end];
            # The panel was checked by buffer_ready and remains frozen.
            # Remove a contiguous run at its first position. Reinsert in
            # reverse after the same boundary. Row zero is the hidden anchor.
            if ($end - $index >= 4) {
                for my $i ($index .. $end - 1) {
                    return 0 unless netbar_sidebar_empty();
                    my $line = netbar_sidebar_line_at($view, $index + 1) or return 0;
                    return 0 unless $line->get_text(Irssi::COLORING_RAW())
                        eq $netbar_sidebar_buffer_raw[$i + 1];
                    $view->remove_line($line);
                }
                for my $i (reverse $index .. $end - 1) {
                    return 0 unless netbar_sidebar_empty();
                    my $prev = netbar_sidebar_line_at($view, $index) or return 0;
                    $sidebar->print_after($prev, Irssi::MSGLEVEL_NEVER(), $texts_ref->[$i]);
                    $netbar_sidebar_buffer_text[$i] = $texts_ref->[$i];
                }
                $index = $end - 1;
                next;
            }
        }
        # Resolve immediately before each mutation. Never dereference a wrapper
        # after removing its line, or carry the previous row across that removal.
        {
            my $lines = netbar_sidebar_live_lines($view, $height);
            return 0 unless $lines;
            return 0 unless netbar_sidebar_empty();
            $view->remove_line($lines->[$index + 1]);
        }
        my $previous = $view->get_lines();
        for (1 .. $index) {
            return 0 unless $previous;
            $previous = $previous->next();
        }
        return 0 unless $previous;
        $sidebar->print_after($previous, Irssi::MSGLEVEL_NEVER(), $new_text);
        undef $previous;
        $netbar_sidebar_buffer_text[$index] = $new_text;
    }
    my $lines = netbar_sidebar_live_lines($view, $height);
    return 0 unless $lines;
    @netbar_sidebar_buffer_raw = map {
        $_->get_text(Irssi::COLORING_RAW())
    } @$lines;
    $view->redraw();
    return 1;
}

# Only visible, unread rows participate. Keep positions in the same snapshot
# as mouse hit testing, so scroll, paging and renumbering replace them together.
sub matrix_sync_number_timer {
    my $numbers = Irssi::settings_get_bool('matrix_blink_numbers');
    unless (matrix_motion_allowed() && grep {
        $_->{status_start} || ($numbers && (defined($_->{alert_number}) || $_->{plus_col}))
    } @netbar_sidebar_mouse_rows) {
        matrix_stop_number_timer();
        return;
    }
    $matrix_number_timer //= Irssi::timeout_add(600, 'matrix_number_tick', 0);
}

sub matrix_number_tick {
    return unless matrix_motion_allowed();
    return if $matrix_unloading || $netbar_sidebar_shutting_down;
    return unless Irssi::settings_get_bool('network_statusbars_enabled');
    my $numbers = Irssi::settings_get_bool('matrix_blink_numbers');
    return if $netbar_sidebar_layout_guard || !$netbar_sidebar_layout_ready
        || $matrix_refresh_freeze_depth || $netbar_matrix_running
        || defined($netbar_mouse_resize_tag) || $force_layout;
    return if defined($netbar_matrix_screen_attached) && !$netbar_matrix_screen_attached;

    return if matrix_defer_paint('numbers');
    # Never address cells on an unverified layout or outside the left pane.
    my $size = '';
    return unless -t STDERR && ioctl(STDERR, 0x5413, $size);
    my ($rows, $cols) = unpack('S4', $size);
    my $win = Irssi::active_win();
    my $panel = netbar_sidebar_window();
    return unless $panel && $win && !netbar_sidebar_is_window($win) && netbar_sidebar_empty();
    my $width = $netbar_sidebar_mouse_width;
    return unless $rows && $cols && $rows == $netbar_sidebar_mouse_height
        && $rows == $panel->{height} && $width == $panel->{width}
        && $cols == $width + 1 + $win->{width} && !matrix_window_scrolled($panel)
        && netbar_sidebar_buffer_ready($width, $rows);

    my ($cells, $labels, $pluses) = ('', '', '');
    for my $i (0 .. $#netbar_sidebar_mouse_rows) {
        my $row = $netbar_sidebar_mouse_rows[$i];
        # A folded network can have a Status alert at the same time.
        # The column belongs to this visible row, including sticky headers.
        if ($numbers && (my $col = $row->{plus_col})) {
            $pluses .= sprintf("\e[%d;%dH+", $i + 1, $col)
                if $col >= 1 && $col < $width && $i < $rows
                && $collapsed_networks{lc($row->{mouse_network} // '')};
        }
        if (my $col = $row->{status_start}) {
            my $key = lc($row->{mouse_network} // '');
            # Acknowledgement can arrive before the next layout refresh.
            next unless $status_attention_by_network{$key}
                && $col >= 1 && $col + length('Status') - 1 < $width && $i < $rows;
            $labels .= sprintf("\e[%d;%dHStatus", $i + 1, $col);
            next;
        }
        next unless $numbers;
        my $digits = $row->{alert_number};
        next unless defined($digits) && $digits =~ /\A[0-9]+\z/;
        my $end = int($row->{number_end} // 0);
        my $start = $end - length($digits) + 1;
        next unless $start >= 1 && $end < $width && $i < $rows;
        $cells .= sprintf("\e[%d;%dH%s", $i + 1, $start, $digits);
    }
    return unless length($cells) || length($labels) || length($pluses);

    # Send the alerts as one self-contained transaction
    # to the same tty (including Screen's virtual terminal). Save/restore cursor
    # and rendition, no visibility, shape, input or focus changes.
    # One timer and one terminal write for all visible alerts.
    my $next = !$matrix_alert_bright;
    my $out = '';
    $out .= ($next ? "\e[0;" . matrix_accent_ansi() . ";40m" : "\e[0;90;40m") . $cells if length $cells;
    $out .= ($next ? "\e[0;92;40m" : "\e[0;90;40m") . $pluses if length $pluses;
    $out .= ($next ? "\e[0;97;40m" : "\e[0;90;40m") . $labels if length $labels;
    $matrix_alert_bright = $next if netbar_matrix_write("\e7" . $out . "\e[0m\e8");
}

# Reserve exactly one row outside the scrollable list. The inbox uses the
# same capacity for its page controls and for computing the next offset.
sub matrix_panel_capacity {
    my ($height) = @_;
    return $height >= 2 ? $height - 1 : $height;
}

sub matrix_private_count {
    my ($server) = @_;
    my $tag = netbar_network_name_for_server($server);
    return unless length $tag;
    ++$matrix_private_activity{$tag};
    netbar_schedule_refresh() unless defined $refresh_timer;
}

sub matrix_private_rows {
    my ($width,$capacity) = @_;
    return () if $capacity < 1;
    my %nets = map { $_ => 1 } grep { length }
        map { netbar_network_name_for_server($_) } Irssi::servers();
    $nets{$_} = 1 for keys %matrix_private_activity;
    my @names = sort { netbar_natural_network_sort($a,$b) } keys %nets;
    my $pad = int(($width-13)/2);
    my $gap = matrix_panel_line($width,'','%K');
    my @rows = (matrix_panel_line($width,(' ' x ($pad > 0 ? $pad : 0)).'Notifications','%G'));
    my $spaced = 1+2*@names <= $capacity;
    push @rows, $gap if !$spaced && @names+2 <= $capacity;
    my $inset = $width >= 30 ? 3 : 1;
    for my $tag (@names) {
        push @rows, $gap if $spaced;
        last if @rows >= $capacity;
        my $pm = $matrix_private_activity{$tag} // 0;
        my $count = 'PM '.($pm > 9999 ? '9999+' : $pm);
        my $room = $width - 2*$inset - length($count);
        my $label = matrix_text_truncate_cells(netbar_plain_dynamic_text($tag),$room-1);
        my $text = (' ' x $inset).$label.(' ' x ($room - matrix_text_width($label))).$count;
        push @rows, matrix_panel_line($width,$text,$pm ? '%G' : '%w');
    }
    return @rows;
}

{
# Global journal options are deliberately separate from named profiles.
my $root = Irssi::get_irssi_dir() . '/matrix';
my $cfg_file = "$root/logging.json";
my $log_dir = "$root/logs";
my %initial = (enabled=>0,channels=>1,pm=>1,events=>1,status=>1,hidden=>0,rotation=>'daily',retention=>0);
my %pref = %initial;
my ($raw_config,$log_fault,$log_errors,$queue_bytes) = ('','',0,0);
my (%queue,@paths,$flush_id);
my $stopped = 0;
my ($native_warned,$bad_config)=(0,0);
# Storage scans hold only a short directory stack and one bounded copy
# buffer. No whole history or list of users is kept in memory.
my ($scan_timer,$maintenance,$trim,$today,$today_bytes);
my (@stack,%counts,$cutoff,$pending_stats);
my @days=(0,7,30,90,180,365);
my @rotation=qw(daily monthly single);
sub matrix_log_valid {
    my ($k,$v)=@_;
    return 0 if !exists($initial{$k}) || !defined($v) || ref($v);
    return scalar(grep { $_ eq $v } @rotation) if $k eq 'rotation';
    return scalar(grep { $_ eq $v } @days) if $k eq 'retention';
    return $v =~ /\A[01]\z/;
}
sub matrix_log_bytes {
    my $b=shift;
    return '...' unless defined $b;
    for my $unit (qw(B KiB MiB GiB TiB)) {
        return $unit eq 'B' ? "$b B" : sprintf('%.1f %s',$b,$unit) if $b<1024 || $unit eq 'TiB';
        $b/=1024;
    }
}
sub matrix_log_track {
    my ($n)=@_;
    my $day=strftime('%Y-%m-%d',localtime());
    ($today,$today_bytes)=($day,0) if ($today//'') ne $day;
    $today_bytes+=$n;
}
sub matrix_log_badge {
    my ($pad)=@_;
    my $state=matrix_log_state();
    return ' ' x $pad if $state eq 'Off' || $state eq 'On' || $pad<1;
    my ($col,$word)=('%R','ERR');
    my $label=$pad>=length($word)+4 ? " ● $word" : $pad>=length($word)+1 ? $word : substr($word,0,1);
    return $col.$label.(' ' x ($pad-length($label)));
}
sub matrix_log_limit_day {
    my ($days,$stamp)=@_;
    my @t=localtime($stamp // time());
    my $start=POSIX::mktime(0,0,12,$t[3]-$days+1,$t[4],$t[5],0,0,-1);
    die "cutoff\n" unless defined($start) && $start>0;
    return strftime('%Y-%m-%d',localtime($start));
}
sub matrix_log_abandon {
    return unless $trim;
    close $trim->{out} if $trim->{out};
    unlink $trim->{tmp} if $trim->{tmp};
    undef $trim;
}
sub matrix_log_scan_stop {
    Irssi::timeout_remove($scan_timer) if defined $scan_timer;
    undef $scan_timer;
    matrix_log_abandon();
    @stack=(); $cutoff=''; $pending_stats=0;
}
sub matrix_log_open_dir {
    my ($dir,$level)=@_;
    matrix_log_check_dir($dir,0);
    opendir(my $dh,$dir) or die "open directory\n";
    push @stack,{dir=>$dir,level=>$level,dh=>$dh};
}
sub matrix_log_scan_start {
    my ($purge)=@_;
    if (@stack) {
        if (!$purge && $cutoff) { $pending_stats=1;return; }
        return if !$purge;
        matrix_log_scan_stop();
    }
    %counts=(Networks=>0,Channels=>0,PM=>0,Bytes=>0,Skipped=>0) unless $purge;
    return if !-e $log_dir && !-l $log_dir;
    my $ok=eval {
        matrix_log_check_dir($root,0);
        $cutoff=$purge ? matrix_log_limit_day($pref{retention}) : '';
        matrix_log_open_dir($log_dir,'root');
        $scan_timer=Irssi::timeout_add_once(20,'matrix_log_scan_step',0);
        1;
    };
    if (!$ok) { matrix_log_scan_stop();$counts{Skipped}++; }
}
sub matrix_log_maintenance {
    undef $maintenance;
    return unless !$stopped && $pref{enabled} && $pref{retention} && !$log_fault;
    matrix_log_scan_start(1);
    $maintenance=Irssi::timeout_add_once(3600000,'matrix_log_maintenance',0);
}
sub matrix_log_replan {
    matrix_log_scan_stop();
    Irssi::timeout_remove($maintenance) if defined $maintenance;
    undef $maintenance;
    matrix_log_maintenance();
}
sub matrix_log_validate_stack {
    matrix_log_check_dir($root,0);
    matrix_log_check_dir($_->{dir},0) for @stack;
}
sub matrix_log_inspect {
    my ($entry,$file,$leaf)=@_;
    my $in=matrix_log_open($file,O_RDONLY);
    return unless matrix_log_guard_file($in);
    my @s=stat $in;
    if (!$cutoff) {
        $counts{Bytes}+=$s[7];
        for my $dir (@stack) {
            my $k=$dir->{level};
            next unless $k eq 'Networks' || $k eq 'Channels' || $k eq 'PM';
            if (!$dir->{counted}) { ++$counts{$k}; $dir->{counted}=1; }
        }
        return;
    }
    my ($day)=$leaf =~ /\A(\d{4}-\d\d-\d\d)\.log\z/;
    return if $day && $day ge $cutoff;
    return if $leaf =~ /\A(\d{4}-\d\d)\.log\z/ && $1 gt substr($cutoff,0,7);
    $trim={in=>$in,dir=>$entry->{dir},file=>$file,day=>$day,rest=>'',size=>$s[7],stamp=>$s[9],
           dev=>$s[0],ino=>$s[1],kept=>0,expired=>0};
}
sub matrix_log_trim_step {
    my $t=$trim;
    my $n=sysread($t->{in},my $block,32768);
    die "read\n" unless defined $n;
    if ($n) {
        die "changed\n" if (stat($t->{in}))[7] != $t->{size};
        my @lines=split /\n/,$t->{rest}.$block,-1;
        $t->{rest}=pop @lines;
        die "invalid line\n" if length($t->{rest})>65536;
        for my $line (@lines) {
            $line =~ /\A\[(?:(\d{4}-\d\d-\d\d) )?\d\d:\d\d:\d\d\] / or die "foreign\n";
            my $day=$t->{day} // $1;
            die "foreign\n" unless $day && (!defined($t->{day}) || !defined($1));
            if ($day lt $cutoff) { ++$t->{expired};next; }
            # Retain the whole file if dates are out of sequence. A recent
            # first record makes the usual single-file scan constant time.
            if (!$t->{expired}) { undef $trim;return; }
            unless ($t->{out}) {
                require File::Temp;
                ($t->{out},$t->{tmp})=File::Temp::tempfile('.matrix-trim-XXXXXXXX',DIR=>$t->{dir},UNLINK=>0);
                binmode $t->{out},':raw' or die "temp\n";
                print {$t->{out}} "# MATRIX IRC log v1\n" or die "temp\n";
            }
            print {$t->{out}} $line."\n" or die "temp\n";
            ++$t->{kept};
        }
        return;
    }
    die "partial\n" if length($t->{rest});
    if (!$t->{expired}) { undef $trim; return; }
    if ($t->{out}) {
        $t->{out}->flush && $t->{out}->sync or die "flush\n";
        close $t->{out} or die "close\n";
        delete $t->{out};
    }
    # Revalidate the setting and identity just before removing old entries.
    my $lock=matrix_profile_lock(0);
    die "changed\n" unless matrix_log_read() eq $raw_config && $pref{enabled} && $pref{retention} && !$log_fault;
    matrix_log_validate_stack();
    flock($t->{in},Fcntl::LOCK_EX()|Fcntl::LOCK_NB()) or die "busy\n";
    my @s=lstat $t->{file};
    die "changed\n" unless matrix_log_regular(@s) && $s[0]==$t->{dev} && $s[1]==$t->{ino}
        && $s[7]==$t->{size} && $s[9]==$t->{stamp};
    if ($t->{kept}) {
        die "changed\n" unless matrix_log_regular(lstat $t->{tmp});
        rename($t->{tmp},$t->{file}) or die "rename\n";
    }
    else { unlink($t->{file}) or die "delete\n"; }
    undef $trim;
}
sub matrix_log_scan_one {
    my $d=$stack[-1];
    my $leaf=readdir $d->{dh};
    if (!defined $leaf) { pop @stack; return; }
    return unless $leaf =~ /\A[A-Za-z0-9_#&!+%.-]{1,255}\z/ && $leaf !~ /^\./;
    my $file=$d->{dir}.'/'.$leaf;
    my $type=$d->{level};
    if ($type eq 'root') { matrix_log_open_dir($file,'Networks'); }
    elsif ($type eq 'Networks') {
        matrix_log_open_dir($file,$leaf) if $leaf =~ /\A(?:status|pm|channels)\z/;
    } elsif ($type eq 'pm' || $type eq 'channels') {
        matrix_log_open_dir($file,$type eq 'pm'?'PM':'Channels');
    } elsif ($leaf =~ /\A(?:all|\d{4}-\d\d(?:-\d\d)?)\.log\z/) {
        matrix_log_inspect($d,$file,$leaf);
    }
}
sub matrix_log_scan_step {
    undef $scan_timer;
    return matrix_log_scan_stop() if $stopped || ($cutoff && $log_fault);
    my $start=time();
    for (1..64) {
        last unless @stack;
        my $ok=eval {
            if ($trim) { matrix_log_trim_step(); } else { matrix_log_scan_one(); }
            1;
        };
        unless ($ok) { matrix_log_abandon();++$counts{Skipped}; }
        last if time()-$start>0.004;
    }
    if (@stack) {
        $scan_timer=Irssi::timeout_add_once(20,'matrix_log_scan_step',0);
        return;
    }
    my $repeat=$pending_stats;
    $pending_stats=0;
    $cutoff='';
    if ($repeat) { matrix_log_scan_start(0); }
    elsif ($matrix_menu && $matrix_menu->{id} eq 'logs' && ($matrix_menu->{tool_page}//'') eq 'details') {
        netbar_schedule_refresh();
    }
}

# Only keep transient display masks inside the current Irssi process.
# No channel names or in-flight messages are stored in the settings file.
sub matrix_log_handoff {
    $Irssi::MATRIX_LOG_HANDOFF = {
        root=>$root, hidden=>{%matrix_hidden_channels}, day=>$today, bytes=>$today_bytes
    };
}
sub matrix_log_resume {
    my $prior=$Irssi::MATRIX_LOG_HANDOFF;
    undef $Irssi::MATRIX_LOG_HANDOFF;
    return unless ref($prior) eq 'HASH' && ($prior->{root}//'') eq $root;
    ($today,$today_bytes)=@$prior{qw(day bytes)};
    %matrix_hidden_channels=%{$prior->{hidden}} if ref($prior->{hidden}) eq 'HASH';
}
sub matrix_log_native {
    return unless $pref{enabled} && !$stopped;
    my $native=Irssi::settings_get_bool('autolog') || scalar(grep { $_->{opened} } eval { Irssi::logs() });
    if ($native && !$native_warned) {
        Irssi::print('MATRIX: Irssi logging is also enabled. It may keep separate copies even during Privacy.',
            Irssi::MSGLEVEL_CLIENTERROR());
    }
    $native_warned=$native?1:0;
}

sub matrix_log_guard_file {
    my ($fh)=@_;
    my $header="# MATRIX IRC log v1\n";
    return 0 unless -s $fh;
    my $len=length $header;
    defined(sysseek($fh,0,0)) or die "seek\n";
    my $read=sysread($fh,my $first,$len);
    die "foreign file\n" unless defined $read && $read==$len && $first eq $header;
    return 1;
}

my %signals;
sub matrix_log_state {
    return 'Error' if $log_fault;
    return 'Off' unless $pref{enabled};
    return 'On';
}
sub matrix_log_ready {
    return !$stopped && !$matrix_unloading && $pref{enabled} && !$log_fault;
}
sub matrix_log_check_dir {
    my ($path,$make) = @_;
    my @s = lstat $path;
    if (!@s && $!{ENOENT} && $make) {
        mkdir($path,0700) or $!{EEXIST} or die "mkdir\n";
        @s = lstat $path;
    }
    die "directory\n" unless @s && Fcntl::S_ISDIR($s[2]) && $s[4]==$< && !($s[2]&0077);
}
sub matrix_log_regular {
    return @_ && Fcntl::S_ISREG($_[2]) && $_[4]==$< && $_[3]==1 && !($_[2]&0077);
}
sub matrix_log_open {
    my ($path,$flags) = @_;
    my @s = lstat $path;
    die "unsafe file\n" if @s && !matrix_log_regular(@s);
    die "file\n" if !@s && !$!{ENOENT};
    sysopen(my $fh,$path,$flags|$MATRIX_O_NOFOLLOW|O_NONBLOCK,0600) or die "open\n";
    my @fd=stat $fh;
    die "unsafe file\n" unless matrix_log_regular(@fd)
        && (!@s || ($s[0]==$fd[0] && $s[1]==$fd[1]));
    binmode $fh,':raw' or die "binmode\n";
    return $fh;
}
sub matrix_log_read {
    return '' unless matrix_profile_dir(0);
    my @s = lstat $cfg_file;
    return '' if !@s && $!{ENOENT};
    my $fh=matrix_log_open($cfg_file,O_RDONLY);
    my $raw='';
    while (length($raw)<=4096) {
        my $n=sysread($fh,my $part,4097-length($raw));
        next if !defined($n) && $!{EINTR};
        die "read\n" unless defined $n;
        last unless $n;
        $raw.=$part;
    }
    close $fh;
    die "invalid config\n" unless length($raw) && length($raw)<=4096;
    return $raw;
}
sub matrix_log_config {
    my ($raw)=@_;
    my %cfg=%initial;
    if (length $raw) {
        require JSON::PP;
        my $obj=JSON::PP->new->max_depth(3)->decode($raw);
        die "invalid config\n" unless ref($obj) eq 'HASH' && ($obj->{version}//'') eq '1';
        delete $obj->{version};
        for my $k (keys %$obj) {
            my $v=$obj->{$k};
            # Accept legacy files without changing them just by loading.
            next if $k eq 'pause' && defined($v) && !ref($v) && $v =~ /\A[01]\z/;
            die "invalid config\n" unless matrix_log_valid($k,$v);
            $cfg{$k}=$k eq 'rotation' ? $v : 0+$v;
        }
    }
    return %cfg;
}
sub matrix_log_write_config {
    my ($next)=@_;
    my $lock=matrix_profile_lock(1);
    die "modified\n" unless matrix_log_read() eq $raw_config;
    matrix_log_check_dir($log_dir,1) if $next->{enabled};
    require JSON::PP;
    require File::Temp;
    my $out=JSON::PP->new->canonical->pretty->encode({%$next,version=>1});
    my ($fh,$path)=File::Temp::tempfile('.logging-XXXXXXXX',DIR=>$root,UNLINK=>0);
    my $ok=eval {
        print {$fh} $out or die;
        $fh->flush && $fh->sync or die;
        close $fh or die;
        rename $path,$cfg_file or die;
        1;
    };
    if (!$ok) { unlink $path; die "save\n"; }
    $raw_config=$out;
}
sub matrix_log_fail {
    my ($why)=@_;
    ++$log_errors;
    $log_fault=$why;
    matrix_log_scan_stop();
    Irssi::timeout_remove($maintenance) if defined $maintenance;
    undef $maintenance;
    %queue=(); @paths=(); $queue_bytes=0;
    Irssi::timeout_remove($flush_id) if defined $flush_id;
    undef $flush_id;
    Irssi::print('MATRIX: Logs stopped. '.$why,Irssi::MSGLEVEL_CLIENTERROR()) unless $stopped;
    netbar_schedule_refresh() unless $stopped;
    return 0;
}
sub matrix_log_pathpart {
    my ($text)=@_;
    utf8::encode($text) if utf8::is_utf8($text);
    $text =~ s/([^A-Za-z0-9_#&!+\-])/sprintf("%%%02X",ord $1)/ge;
    die "path\n" unless length($text) && length($text)<=250;
    return $text;
}
sub matrix_log_append {
    my ($rel,$buf)=@_;
    matrix_log_check_dir($root,0);
    matrix_log_check_dir($log_dir,1);
    my @parts=split m{/},$rel;
    my $leaf=pop @parts;
    my $dir=$log_dir;
    for my $part (@parts) {
        $dir.="/$part";
        matrix_log_check_dir($dir,1);
    }
    my $fh=matrix_log_open("$dir/$leaf",Fcntl::O_RDWR()|O_CREAT|Fcntl::O_APPEND());
    flock($fh,Fcntl::LOCK_EX()|Fcntl::LOCK_NB()) or die "busy\n";
    # A concurrent retention pass might have replaced a file after open.
    my @now=lstat "$dir/$leaf";
    my @fd=stat $fh;
    die "changed\n" unless matrix_log_regular(@now) && $now[0]==$fd[0] && $now[1]==$fd[1];
    $buf="# MATRIX IRC log v1\n".$buf unless matrix_log_guard_file($fh);
    my $done=0;
    while ($done<length($buf)) {
        my $n=syswrite($fh,$buf,length($buf)-$done,$done);
        next if !defined($n) && $!{EINTR};
        die "write\n" unless $n;
        $done+=$n;
    }
    close $fh or die "close\n";
    matrix_log_track($done);
}
sub matrix_log_schedule {
    return unless @paths && !defined($flush_id);
    $flush_id=Irssi::timeout_add_once(150,'matrix_log_tick',0);
}
sub matrix_log_tick { undef $flush_id; matrix_log_flush(16); }
sub matrix_log_flush {
    my ($budget)=@_;
    Irssi::timeout_remove($flush_id) if defined $flush_id;
    undef $flush_id;
    while (@paths && (!defined($budget) || $budget-- > 0)) {
        my $rel=shift @paths;
        my $buf=delete $queue{$rel};
        $queue_bytes-=length($buf);
        my $ok=eval { matrix_log_append($rel,$buf); 1 };
        return matrix_log_fail('Check log storage, permissions and free space. Pending lines may be lost.') unless $ok;
    }
    matrix_log_schedule();
    return 1;
}
sub matrix_log_clean {
    my ($line)=@_;
    $line //= '';
    utf8::encode($line) if utf8::is_utf8($line);
    $line =~ s/\x1b\[[0-?]*[ -\/]*[@-~]//g;
    $line =~ s/\x03(?:[0-9]{1,2}(?:,[0-9]{1,2})?)?|\x04(?:[0-9A-Fa-f]{6}(?:,[0-9A-Fa-f]{6})?)?//g;
    $line =~ tr/\x00-\x1f\x7f//d;
    if ($line =~ /[\x80-\xff]/) {
        my $text=decode('UTF-8',$line,Encode::FB_DEFAULT());
        $text =~ s/[\x{80}-\x{9f}\x{2028}\x{2029}\x{202a}-\x{202e}\x{2066}-\x{2069}]//g;
        $line=Encode::encode_utf8($text);
    }
    return '[redacted]' if $line =~ /(?:\b(?:identify|authenticate|pass(?:word)?|passwd|oper|token|secret|sasl|apikey|api_key|authorization)\s*[:= ]\s*\S|(?:^| )\/(?:msg|quote|raw|join|connect|server|mode|oper|set|ns|cs|nickserv|chanserv)\s)/i;
    return $line;
}
sub matrix_log_record {
    my ($server,$kind,$target,$body,$now)=@_;
    return unless matrix_log_ready() && $pref{$kind} && $server;
    my $tag=netbar_network_name_for_server($server);
    return unless length($tag);
    my $dir=matrix_log_pathpart($tag);
    if ($kind eq 'status') { $dir.='/status'; }
    else {
        return unless defined $target && length $target;
        if ($kind eq 'pm') {
            return if $target =~ /\A(?:NickServ|ChanServ|AuthServ|OperServ|MemoServ|HostServ|BotServ|NS|CS|SASL)(?:\@|\z)/i;
            $dir.='/pm/';
        } else {
            return if !$pref{hidden} && exists $matrix_hidden_channels{netbar_channel_key($server,$target)};
            $dir.='/channels/';
        }
        $dir.=matrix_log_pathpart($target);
    }
    my @tm=localtime($now // time());
    my $daily=$pref{rotation} eq 'daily';
    my $leaf=$pref{rotation} eq 'single' ? 'all.log' : strftime($daily?'%Y-%m-%d.log':'%Y-%m.log',@tm);
    my $file=$dir.'/'.$leaf;
    my $line=strftime($daily?'[%H:%M:%S] ':'[%Y-%m-%d %H:%M:%S] ',@tm).matrix_log_clean($body)."\n";
    if ($queue_bytes+length($line)>1048576 || (!exists($queue{$file}) && @paths>=256)) {
        return unless matrix_log_flush(8);
    }
    if ($queue_bytes+length($line)>1048576 || (!exists($queue{$file}) && @paths>=256)) {
        return matrix_log_fail('Queue full. Some lines were not saved.');
    }
    push @paths,$file unless exists $queue{$file};
    $queue{$file}.=$line;
    $queue_bytes+=length($line);
    matrix_log_schedule();
}

sub matrix_log_channel {
    my ($s,$target)=@_;
    return unless defined($target) && length($target);
    $target =~ s/\A[\@\%+]+(?=[#&!])//;
    return unless $s->ischannel($target);
    my $ch=$s->channel_find($target);
    return $ch ? $ch->{name} : $target;
}
sub matrix_log_chat {
    my ($mode,$s,$msg,$nick,$addr,$dest)=@_;
    return unless defined($msg) && defined($nick) && defined($dest);
    my $own = $mode =~ /own/;
    my $chan=matrix_log_channel($s,$dest);
    my ($kind,$target)=$chan ? ('channels',$chan) : ('pm',$own ? $dest : $nick);
    if ($mode =~ /notice/ && !$own && !$chan && !length($addr//'')) {
        return matrix_log_record($s,'status',undef,"NOTICE $nick $msg");
    }
    return if $kind eq 'pm' && $msg =~ /\A(?:login|auth|register|identify|ghost|recover|release|set\s+password)\s+/i;
    my $text=$mode =~ /action/ ? "* $nick $msg" : $mode =~ /notice/ ? "-$nick- $msg" : "<$nick> $msg";
    matrix_log_record($s,$kind,$target,$text);
}
sub matrix_log_member {
    my ($s,$nick,$body,$old)=@_;
    return unless $pref{events};
    for my $ch ($s->channels()) {
        next unless $ch->nick_find($nick) || (defined($old) && $ch->nick_find($old));
        matrix_log_record($s,'events',$ch->{name},$body);
    }
}
sub matrix_log_event {
    my ($sig,$s,@p)=@_;
    my ($a,$b,$c,$d,$e)=@p;
    if ($sig =~ /\Amessage (?:public|private|irc (?:op_public|action|notice))\z/) {
        matrix_log_chat($sig,$s,@p);
    } elsif ($sig =~ /\Amessage (?:irc )?own_(?:public|private|action|notice|wall)\z/) {
        matrix_log_chat($sig,$s,$a,$s->{nick},undef,$b);
    } elsif ($sig eq 'message join') {
        matrix_log_record($s,'events',$a,">>> $b joined $a");
    } elsif ($sig eq 'message part') {
        matrix_log_record($s,'events',$a,"<<< $b left $a".(length($d//'')?" ($d)":''));
    } elsif ($sig eq 'message kick') {
        matrix_log_record($s,'events',$a,"*** $c kicked $b".(length($e//'')?" ($e)":''));
    } elsif ($sig eq 'message topic') {
        matrix_log_record($s,'events',$a,"*** $c changed the topic to ".($b//''));
    } elsif ($sig eq 'message irc mode') {
        return unless matrix_log_channel($s,$a);
        my ($flags)=split / /,($d//'');
        my $mode=($d//'') =~ /(?:^| )[+-][A-Za-z+-]*k/ ? "$flags [redacted]" : ($d//'');
        matrix_log_record($s,'events',$a,"*** $b set mode $mode");
    } elsif ($sig eq 'message quit') {
        matrix_log_member($s,$a,"<<< $a quit".(length($c//'')?" ($c)":''));
    } elsif ($sig eq 'message nick' || $sig eq 'message own_nick') {
        my $line="~~> $b is now known as $a";
        matrix_log_member($s,$a,$line,$b);
        if ($pref{pm} && $pref{events} && $sig eq 'message nick'
            && ($s->query_find($b) || $s->query_find($a))) {
            matrix_log_record($s,'pm',$b,$line);
        }
    } elsif ($sig eq 'ctcp msg' || $sig eq 'ctcp reply') {
        my ($cmd)=split / /,uc($a//'');
        return unless ($cmd//'') =~ /\A(?:PING|TIME|VERSION|CLIENTINFO|USERINFO|FINGER|DCC|SOURCE|UTC)\z/;
        my $ch=matrix_log_channel($s,$d);
        return if $ch && !$pref{hidden} && exists $matrix_hidden_channels{netbar_channel_key($s,$ch)};
        matrix_log_record($s,'status',undef,($sig eq 'ctcp msg'?'CTCP':'CTCP reply')." $cmd from $b");
    } elsif ($sig eq 'server event') {
        return unless ($a//'') =~ /\A([45]\d\d|ERROR)(?: |\z)/;
        matrix_log_record($s,'status',undef,"Server error $1");
    } elsif ($sig =~ /\Aserver (connected|disconnected|connect failed)\z/) {
        matrix_log_record($s,'status',undef,"Server $1");
    }
}
sub matrix_log_bind {
    for my $sig (split /,/, 'message public,message private,message irc op_public,message own_public,message own_private,message irc action,message irc own_action,message irc notice,message irc own_notice,message irc own_wall,message join,message part,message kick,message topic,message irc mode,message quit,message nick,message own_nick,ctcp msg,ctcp reply,server event,server connected,server disconnected,server connect failed') {
        my $event=$sig;
        my $cb=sub {
            return unless matrix_log_ready();
            return if $event eq 'server event' && ($_[1]//'') !~ /\A(?:[45]\d\d|ERROR)(?: |\z)/;
            my $ok=eval { matrix_log_event($event,@_); 1 };
            matrix_log_fail('Could not process an IRC event.') unless $ok;
        };
        $signals{$event}=$cb;
        Irssi::signal_add_first($event,$cb);
    }
}
sub matrix_log_boot {
    my $ok=eval {
        $bad_config=1;
        $raw_config=matrix_log_read();
        %pref=matrix_log_config($raw_config);
        $bad_config=0;
        if ($pref{enabled}) { matrix_log_check_dir($log_dir,1); }
        1;
    };
    matrix_log_fail('Check matrix/logging.json and directory permissions.') unless $ok;
    matrix_log_resume();
    matrix_log_replan();
    matrix_log_bind();
    Irssi::signal_add_last('setup changed', 'matrix_log_native');
    Irssi::signal_add_last('log started', 'matrix_log_native');
    matrix_log_native();
}
sub matrix_log_shutdown {
    matrix_log_scan_stop();
    Irssi::timeout_remove($maintenance) if defined $maintenance;
    undef $maintenance;
    $stopped=1;
    Irssi::signal_remove('setup changed','matrix_log_native');
    Irssi::signal_remove('log started','matrix_log_native');
    matrix_log_flush();
    matrix_log_handoff();
    for my $sig (keys %signals) {
        Irssi::signal_remove($sig,$signals{$sig});
    }
    %signals=();
}

sub matrix_log_set {
    my ($key,$val)=@_;
    return unless matrix_log_valid($key,$val);
    return matrix_log_fail('Repair logging.json and reload Matrix.') if $bad_config;
    return if $log_fault && $key ne 'enabled';
    my %next=(%pref,$key=>($key eq 'rotation' ? $val : 0+$val));
    my $ok=eval { matrix_log_write_config(\%next);1 };
    return matrix_log_fail('Cannot save logging.json. Check permissions or reload after another edit.') unless $ok;
    %pref=%next;
    $native_warned=0 unless $pref{enabled};
    $log_fault='';
    matrix_log_native();
    matrix_log_flush() unless $pref{enabled};
    matrix_log_replan() if $key eq 'enabled' || $key eq 'retention';
    netbar_schedule_refresh();
    return 1;
}
sub matrix_log_command {
    my $arg=lc($_[0]);
    return if $matrix_privacy || $matrix_unloading;
    if ($arg eq 'on') {
        return unless matrix_log_set('enabled',1);
    } elsif (length $arg && $arg ne 'status') {
        return netbar_navigation_notice('MATRIX: Logs '.matrix_log_state().'. To stop logging use Menu > System > Logs > Logging.');
    }
    netbar_navigation_notice('MATRIX: Logs '.matrix_log_state().'. '.$log_fault);
}
sub matrix_log_page {
    my ($page,$width)=@_;
    my $small=$width<27;
    my $flag=sub { return $pref{$_[0]} ? 'On' : 'Off' };
    if ($page eq 'rotation') {
        return ('Rotation',map { ['rotate '.$_,ucfirst($_),$_ eq $pref{rotation}?'*':''] } @rotation);
    }
    if ($page eq 'retention') {
        return ('Retention',map { ['keep '.$_,$_?"$_ days":'Forever',$_==$pref{retention}?'*':''] } @days);
    }
    if ($page =~ /\Aconfirm (\d+)\z/) {
        return ('Retention?', ['',"Keep $1 days"],['','Delete older logs','','%R'],
            ['cancel','Cancel','','%G'],['apply','Apply','','%R']);
    }
    if ($page eq 'details') {
        matrix_log_track(0);
        my $busy=@stack;
        return ('Log details',['','Logging',matrix_log_state()],
            (map { ['',$_,$busy?'...':$counts{$_}//0] } qw(Networks Channels PM)),
            ['', $small?'Today':'Today (session)',matrix_log_bytes($today_bytes)],
            ['', 'Total',$busy?'...':matrix_log_bytes($counts{Bytes})],
            ['', 'Rotation',ucfirst $pref{rotation}],
            ['', 'Keep',$pref{retention}?"$pref{retention}d":'Forever'],
            ['', 'Errors',$log_errors],['','Skipped',$counts{Skipped}//0],['refresh','Refresh','','%W']);
    }
    return ('Logs',
        ['enabled','Logging',matrix_log_state()],
        ['','RECORD'],['channels','Channels',$flag->('channels')],
        ['pm',$small?'Private msgs':'Private messages',$flag->('pm')],
        ['events',$small?'Events':'Channel events',$flag->('events')],
        ['status',$small?'Status':'Network status',$flag->('status')],
        ['','PRIVACY'],['hidden',$small?'Hidden':'Hidden channels',$flag->('hidden')],
        ['','STORAGE'],['rotation','Rotation',ucfirst($pref{rotation})],
        ['retention',$small?'Keep':'Retention',$pref{retention}?"$pref{retention} days":'Forever'],
        ['details','Log details','>']);
}
sub matrix_log_click {
    my ($hit)=@_;
    my $page=$matrix_menu->{tool_page}//'main';
    return unless $page eq ($hit->{item_id}//'');
    my $key=$hit->{action}//'';
    my ($title,@rows)=matrix_log_page($page,40);
    return unless length($key) && grep { $_->[0] eq $key } @rows;
    if ($key eq 'cancel') { return matrix_menu_back(); }
    if ($key eq 'refresh' || $key eq 'details') {
        matrix_log_flush();
        matrix_log_scan_start(0);
        return netbar_refresh_all() if $key eq 'refresh';
    }
    if ($key =~ /\A(?:rotation|retention|details)\z/) {
        $matrix_menu={id=>'logs',tool_page=>$key,page=>0,previous=>$matrix_menu};
    } elsif ($key =~ /\Arotate (\w+)\z/) {
        matrix_log_set('rotation',$1);
        return matrix_menu_back();
    } elsif ($key =~ /\Akeep (\d+)\z/) {
        my $days=$1;
        return matrix_menu_back() if $days==$pref{retention};
        if (!$days) { matrix_log_set('retention',0);return matrix_menu_back(); }
        $matrix_menu={id=>'logs',tool_page=>"confirm $days",page=>0,previous=>$matrix_menu,confirm_after=>time()+0.38};
    } elsif ($key eq 'apply' && $page =~ /\Aconfirm (\d+)\z/) {
        my $days=$1;
        return if time() < $matrix_menu->{confirm_after};
        matrix_log_set('retention',$days);
        $matrix_menu=$matrix_menu->{previous}{previous};
    } elsif ($page eq 'main') {
        matrix_log_set($key,1-$pref{$key});
    }
    netbar_refresh_all();
}

}

# Hit testing and rendering share the right edge, even after a resize.
# The divider has already been excluded from the available width.
sub matrix_panel_button {
    my ($width, $kind, $label, $colour) = @_;
    my $length = length($label) + 4;
    my $pad = $width > $length ? $width - $length - 1 : 0;
    my $menu = $kind eq 'launcher';
    my $end = $pad + $length;
    return {
        key => $menu ? '__sidebar_menu__' : '__privacy_switch__',
        fixed_green => $menu ? 0 : 1,
        text => '%0' . ($menu ? (' ' x $pad) : matrix_log_badge($pad)) . '%K[ ' . $colour . $label . ' %K]',
        plain_length => $end, mouse_kind => $kind, mouse_x_start => $pad,
        ($menu ? () : (privacy_state => $matrix_privacy ? 1 : 0, privacy_end => $end-1)),
    };
}

sub matrix_panel_launcher {
    return matrix_panel_button($_[0], 'launcher', 'Menu', matrix_accent());
}

sub matrix_panel_footer {
    return matrix_panel_button($_[0], 'privacy',
        $matrix_privacy ? 'Privacy ON ' : 'Privacy OFF', $matrix_privacy ? matrix_accent() : '%K');
}

sub netbar_sidebar_render {
    my ($layout_ready) = @_;
    return unless $layout_ready || netbar_sidebar_ensure_layout();

    my $sidebar = netbar_sidebar_window();
    return unless $sidebar && defined($sidebar->{refnum});

    return 0 unless netbar_sidebar_empty();
    my $width = int($sidebar->{width} // 0);
    my $height = int($sidebar->{height} // 0);
    $width = netbar_sidebar_desired_width() if $width < 20;
    if ($height < 1) {
        @netbar_sidebar_mouse_rows = ();
        $netbar_sidebar_mouse_height = -1;
        return;
    }

    my $layout_width = $width - 1; # reserve the divider column
    $layout_width = 1 if $layout_width < 1;
    my $previous_width_override = $netbar_width_override;
    $netbar_width_override = $layout_width;
    my $content_capacity = matrix_panel_capacity($height);
    my @rows = $matrix_privacy ? matrix_private_rows($layout_width,$content_capacity)
        : $matrix_menu ? matrix_menu_rows($layout_width, $content_capacity)
        : $matrix_nick_menu ? nicklist_menu_rows($width - 1, $content_capacity)
        : $matrix_inbox ? matrix_inbox_rows($width - 1, $content_capacity)
        : netbar_build_layout_rows();
    $netbar_width_override = $previous_width_override;

    my $launcher = !$matrix_privacy && !$matrix_menu && !$matrix_nick_menu
        && !$matrix_inbox && $content_capacity > 1;
    # Do not introduce scrolling just to make space for the top margin.
    my $gap = $launcher && $content_capacity >= 7 && @rows != $content_capacity - 1;
    my @visible = ($matrix_privacy || $matrix_menu) ? @rows
        : netbar_sidebar_visible_rows(\@rows, $content_capacity - ($launcher ? 1 : 0) - ($gap ? 1 : 0));
    unshift @visible, matrix_panel_line($layout_width,'','%K') if $gap;
    unshift @visible, matrix_panel_launcher($layout_width) if $launcher;

    my @screen = @visible;
    while (@screen < $content_capacity) {
        push @screen, {
            key          => '__sidebar_blank__',
            text         => '%0%W',
            plain_length => 0,
        };
    }
    push @screen, matrix_panel_footer($layout_width) if $content_capacity < $height;
    $#screen = $height - 1 if @screen > $height;

    # Update hit testing even when the rendered text did not change. A server
    # reconnect may replace Irssi objects while producing the same visible
    # rows; names and server tags below are intentionally resolved on click.
    my $menu_change = $matrix_menu || (@netbar_sidebar_mouse_rows
        && ($netbar_sidebar_mouse_rows[0]{key} // '') eq 'matrix_menu');
    @netbar_sidebar_mouse_rows = @screen;
    $netbar_sidebar_mouse_width = $width;
    $netbar_sidebar_mouse_height = $height;
    $netbar_mouse_layout_width = $netbar_mouse_screen_width;
    $netbar_mouse_layout_height = $netbar_mouse_screen_height;

    my $signature = join("\x1f",
        $width,
        $height,
        map { ($_->{text} // '') . "\x1e" . int($_->{plain_length} // 0)
            . "\x1e" . ($_->{controls} // '') }
            @screen,
    );
    my $buffer_ready = netbar_sidebar_buffer_ready($width, $height);
    if ($signature eq $netbar_sidebar_last_signature && $buffer_ready) {
        matrix_sync_number_timer();
        return;
    }
    $netbar_sidebar_last_signature = $signature;

    my @screen_text = map {
        netbar_sidebar_row_text($_, $width)
    } @screen;

    # Keep a persistent line for every screen row. Ordinary navigation now
    # replaces only rows whose text actually changed; a full buffer rebuild is
    # reserved for initialisation and real sidebar-size changes.
    my ($render_ok, $render_error);
    matrix_with_frozen_refresh(sub {
        $render_ok = eval {
            my $view = $sidebar->view();
            die "sidebar view unavailable\n" unless $view;

            # Partial menu edits and ordinary channel updates keep the
            # incremental path. A bulk replacement requires a verified view.
            my $menu_batch = 0;
            if ($menu_change && $height >= 24) {
                if ($buffer_ready) {
                    my $changed = grep { $netbar_sidebar_buffer_text[$_] ne $screen_text[$_] }
                        0 .. $#screen_text;
                    $menu_batch = 1 if 3 * $changed >= 2 * $height;
                }
                elsif ($matrix_menu && $netbar_sidebar_buffer_width > 0
                        && $netbar_sidebar_buffer_width != $width) {
                    # A split-width correction can arrive just after opening.
                    # Check the prior rows at their original width first.
                    $menu_batch = netbar_sidebar_buffer_ready($netbar_sidebar_buffer_width, $height);
                }
            }
            if (!$buffer_ready || $menu_batch) {
                die "sidebar buffer rebuild failed\n"
                    unless netbar_sidebar_rebuild_buffer(
                        $sidebar,
                        $view,
                        \@screen_text,
                        $width,
                        $height,
                        $menu_batch,
                    );
            }
            elsif (!netbar_sidebar_patch_buffer(
                $sidebar,
                $view,
                \@screen_text,
                $menu_change,
            )) {
                # If an external command altered the technical sidebar
                # scrollback, recover in this same frozen terminal frame.
                die "sidebar buffer recovery failed\n"
                    unless netbar_sidebar_rebuild_buffer(
                        $sidebar,
                        $view,
                        \@screen_text,
                        $width,
                        $height,
                    );
            }
            1;
        };
        $render_error = $@;
    });

    if ($render_ok) {
        matrix_sync_number_timer();
    }
    else {
        netbar_sidebar_forget_buffer();
        Irssi::print(
            'network_statusbars: sidebar render failed: ' . $render_error,
            Irssi::MSGLEVEL_CLIENTERROR(),
        );
    }
}


sub netbar_status_network_is_active {
    my ($network) = @_;
    return 0 unless defined($network) && length($network);
    return 0 unless netbar_status_window_is_active();

    my $active_network = netbar_active_network_name();
    return length($active_network) && lc($active_network) eq lc($network)
        ? 1
        : 0;
}


# Irssi commits a split resize in its redraw loop, after WINDOW SHRINK
# has returned. At 'mainwindow resized' the text view has its final size
# and Irssi has not painted it yet. Replace the old full-width rows here:
# waiting for the scheduled refresh would wrap every divider to a new line.
# This signal also fires for other splits. Do not select or resize windows
# from it, or rebuild the buffer if our own dimensions are unchanged.
sub netbar_sidebar_fit_before_draw {
    return if $matrix_unloading || $netbar_sidebar_shutting_down
        || $netbar_sidebar_layout_guard || !$netbar_sidebar_layout_ready;
    return unless Irssi::settings_get_bool('network_statusbars_enabled');
    my $panel = netbar_sidebar_window() or return;
    my ($width, $height) = @{$panel}{qw(width height)};
    return unless $width && $width >= 20 && $height && $height > 0;
    return if $width == $netbar_sidebar_buffer_width
        && $height == $netbar_sidebar_buffer_height;
    netbar_sidebar_render(1);
}

sub netbar_signal_gui_window_resized {
    undef $netbar_mouse_chat_click;
    undef $netbar_mouse_drag;
    return if $netbar_sidebar_layout_guard;

    # Re-read both width and height after Irssi has finished its own balancing.
    # The one-shot correction plus the one-second watchdog keep the sidebar
    # fixed while the conversation split absorbs all terminal-width changes.
    $netbar_sidebar_last_signature = '';
    netbar_sidebar_schedule_width_recheck();
    netbar_schedule_refresh();
    netbar_matrix_input_cursor_schedule_apply(650)
        if defined &netbar_matrix_input_cursor_schedule_apply;
}


sub netbar_signal_window_destroyed {
    undef $netbar_mouse_chat_click;
    my ($window) = @_;
    return if $netbar_sidebar_shutting_down;

    if ($window && $window->{_irssi}) {
        if ($window->{_irssi} eq $netbar_sidebar_owner_id) {
            $netbar_sidebar_owner_id = '';
            $netbar_sidebar_layout_ready = 0;
        }
    }
    my $destroyed_ref = $window && defined($window->{refnum})
        ? int($window->{refnum})
        : 0;
    my $active = Irssi::active_win();
    my $sidebar_took_focus = $active && netbar_sidebar_is_window($active);
    return unless $sidebar_took_focus
        || ($destroyed_ref
            && $destroyed_ref == $netbar_sidebar_last_content_refnum);

    # When the right-hand window closes, the sidebar briefly receives focus.
    # Cancel its ordinary "return to Status" timer; recovery below will select
    # another joined channel from the same network and rebuild the two panes.
    if (defined $netbar_sidebar_focus_timer) {
        Irssi::timeout_remove($netbar_sidebar_focus_timer);
        $netbar_sidebar_focus_timer = undef;
    }
    netbar_sidebar_schedule_recovery();
}


sub netbar_status_identity_data {
    my ($network) = @_;
    my $server = netbar_server_for_network($network);
    return ('', '') unless $server;

    my $nick_plain = netbar_plain_dynamic_text($server->{nick} // '');
    my $mode_plain = netbar_mode_plain($server->{usermode} // '');
    my $plain = '[' . $nick_plain;
    $plain .= '(' . $mode_plain . ')' if length $mode_plain;
    $plain .= ']';

    return ($plain, netbar_format_dynamic_text($plain));
}


sub netbar_plain_dynamic_text {
    my ($text) = @_;
    $text = matrix_terminal_plain_text($text);
    $text =~ tr/{}/()/;
    return $text;
}

sub netbar_format_dynamic_text {
    my ($text) = @_;
    $text = netbar_plain_dynamic_text($text);
    $text =~ s/%/%%/g;
    return $text;
}

sub netbar_natural_network_sort {
    my ($left, $right) = @_;

    my @left_parts  = split /(\d+)/, lc $left;
    my @right_parts = split /(\d+)/, lc $right;

    while (@left_parts && @right_parts) {
        my $a = shift @left_parts;
        my $b = shift @right_parts;

        my $cmp;
        if ($a =~ /^\d+$/ && $b =~ /^\d+$/) {
            $cmp = $a <=> $b;
        }
        else {
            $cmp = $a cmp $b;
        }
        return $cmp if $cmp;
    }

    return @left_parts <=> @right_parts || lc($left) cmp lc($right);
}

sub netbar_preferred_networks {
    my @networks = @_;
    my $order = Irssi::settings_get_str('network_statusbars_order') // '';

    my @preferred = grep { length } split /[\s,]+/, $order;
    my %rank;
    for my $index (0 .. $#preferred) {
        $rank{lc $preferred[$index]} = $index;
    }

    return sort {
        my $a_rank = exists $rank{lc $a} ? $rank{lc $a} : 1_000_000;
        my $b_rank = exists $rank{lc $b} ? $rank{lc $b} : 1_000_000;
        $a_rank <=> $b_rank || netbar_natural_network_sort($a, $b);
    } @networks;
}

sub netbar_network_name_for_server {
    my ($server) = @_;
    return '' unless $server;
    return $server->{tag} || $server->{chatnet} || '';
}

sub netbar_server_tag {
    my ($server) = @_;
    return '' unless $server;
    return defined($server->{tag}) ? $server->{tag} : '';
}

sub netbar_active_network_name {
    my $window = Irssi::active_win();
    return '' unless $window;

    my $item = $window->{active};
    my $server = $item && $item->{server} ? $item->{server} : undef;

    # In the Status window there is no channel/query item. Use the window's
    # selected server so Ctrl-X still makes IRCnet/IRCnet2 bright/dark in real
    # time while the user is checking server-specific commands there.
    $server = $window->{active_server}
        if !$server && $window->{active_server};
    $server = eval { Irssi::active_server() }
        if !$server;

    return netbar_network_name_for_server($server) if $server;
    return '';
}

sub netbar_network_is_active {
    my ($network) = @_;
    return 0 unless defined($network) && length($network);

    my $active_network = netbar_active_network_name();
    return length($active_network) && lc($active_network) eq lc($network) ? 1 : 0;
}

sub netbar_status_window_is_active {
    my $window = Irssi::active_win();
    return 0 unless $window && defined($window->{refnum});
    return int($window->{refnum}) == 1 ? 1 : 0;
}

sub netbar_status_attention_key_for_context {
    my ($context) = @_;
    my $server;

    if (ref($context)) {
        $server = $context;
    }
    elsif (defined($context) && length($context)) {
        $server = Irssi::server_find_tag($context);
        if (!$server) {
            for my $candidate (Irssi::servers()) {
                next unless $candidate;
                my $network = netbar_network_name_for_server($candidate);
                if ((defined($candidate->{tag}) && lc($candidate->{tag}) eq lc($context))
                    || (length($network) && lc($network) eq lc($context))) {
                    $server = $candidate;
                    last;
                }
            }
        }
        return lc($context) unless $server;
    }
    else {
        my $window = Irssi::active_win();
        my $item = $window ? $window->{active} : undef;
        $server = $item && $item->{server} ? $item->{server} : undef;
        $server = $window->{active_server}
            if !$server && $window && $window->{active_server};
        $server = eval { Irssi::active_server() } unless $server;
    }

    my $network = netbar_network_name_for_server($server);
    return length($network) ? lc($network) : '';
}

sub netbar_clear_status_attention {
    my ($context) = @_;
    return unless keys %status_attention_by_network;
    return unless netbar_status_window_is_active();
    return if $netbar_sidebar_layout_guard || matrix_window_scrolled(Irssi::active_win());

    my $key = netbar_status_attention_key_for_context($context);
    return if $key ne netbar_status_attention_key_for_context();
    return unless length($key) && exists $status_attention_by_network{$key};
    delete $status_attention_by_network{$key};
    netbar_schedule_refresh() if defined &netbar_schedule_refresh;
}

# Mark one network as having an unread line in window 1. The context may be an
# Irssi server object or a server tag/chatnet string (used by PRV-GUARD timers).
sub netbar_mark_status_attention {
    my ($context) = @_;

    my $server;
    if (ref($context)) {
        $server = $context;
    }
    elsif (defined($context) && length($context)) {
        $server = Irssi::server_find_tag($context);
        if (!$server) {
            for my $candidate (Irssi::servers()) {
                next unless $candidate;
                my $network = netbar_network_name_for_server($candidate);
                if ((defined($candidate->{tag}) && lc($candidate->{tag}) eq lc($context))
                    || (length($network) && lc($network) eq lc($context))) {
                    $server = $candidate;
                    last;
                }
            }
        }
    }
    return unless $server;

    my $network = netbar_network_name_for_server($server);
    return unless length $network;

    # Reading Status for network A acknowledges only A. A server-level line
    # arriving for network B must still light B's Status label.
    if (netbar_status_window_is_active() && !$netbar_sidebar_layout_guard
            && !matrix_window_scrolled(Irssi::active_win())) {
        my $active_key = netbar_status_attention_key_for_context();
        return if length($active_key) && $active_key eq lc($network);
    }

    return if $status_attention_by_network{lc $network};
    $status_attention_by_network{lc $network} = 1;
    netbar_schedule_refresh() if defined &netbar_schedule_refresh;
}

sub netbar_signal_status_print {
    my ($dest, $text, $stripped) = @_;
    return unless $dest;
    return if $status_attention_suppression_depth > 0;

    my $window = $dest->{window};
    return unless $window && defined($window->{refnum});
    return unless int($window->{refnum}) == 1;

    # Irssi can route a PM to window 1 or attach a query to it. Private
    # /me and highlighted PMs also carry MSGS. Ignore just this print for
    # Status, preserving pending alerts and CTCP/WHOIS from the same nick.
    return if ($dest->{level} // 0) & Irssi::MSGLEVEL_MSGS();

    my $server = $dest->{server};
    return unless $server;

    my $network = netbar_network_name_for_server($server);
    if (length($network)) {
        my $key = lc($network);
        my $quiet_until = $status_attention_quiet_until_by_network{$key} || 0;
        # AWAY acknowledgements have no nick target. A concurrent CTCP or
        # WHOIS line carries a target and must still reach its own Status.
        if ($quiet_until > time()) {
            return unless length($dest->{target} // '');
        }
        elsif ($quiet_until) {
            delete $status_attention_quiet_until_by_network{$key};
        }
    }

    netbar_mark_status_attention($server);
}

sub netbar_quiet_status_attention_for_server {
    my ($server, $seconds) = @_;
    return unless $server;

    my $network = netbar_network_name_for_server($server);
    return unless length($network);

    $seconds = 3 unless defined($seconds) && $seconds > 0;
    $status_attention_quiet_until_by_network{lc $network} = time() + $seconds;
}

sub netbar_channel_key {
    my ($server, $channel_name) = @_;
    return '' unless $server && defined $channel_name && length $channel_name;

    my $network = netbar_network_name_for_server($server);
    return '' unless length $network;

    return lc($network) . "\0" . matrix_irc_casefold($server, $channel_name);
}

# Preserve Irssi byte strings exactly. Encode decoded Perl strings once.
# Legacy untagged hex entries are still read as raw bytes.
sub matrix_key_token {
    my ($key) = @_;
    my $kind = utf8::is_utf8($key) ? 'u:' : 'b:';
    utf8::encode($key) if $kind eq 'u:';
    return $kind . unpack('H*', $key);
}

sub netbar_saved_channel_keys {
    my ($raw) = @_;
    $raw = '' unless defined $raw;

    my %loaded;
    for my $token (split /,/, $raw) {
        my $unicode = $token =~ s/\Au://;
        $token =~ s/\Ab:// unless $unicode;
        next unless $token =~ /\A[0-9a-fA-F]+\z/ && length($token) % 2 == 0;
        my $key = pack('H*', $token);
        next if $unicode && !utf8::decode($key);
        next unless $key =~ /\0/;
        my ($tag, $channel) = split /\0/, $key, 2;
        # CASEMAPPING may not be known until connect. Keep the saved spelling
        # until a live server can migrate it, especially for ASCII networks.
        $loaded{lc($tag) . "\0" . $channel} = 1;
    }
    return %loaded;
}

# RFC1459 is the broadest supported match. Use it only to narrow the
# search. The live server still decides tag, aliases and CASEMAPPING.
sub netbar_mute_bucket {
    my ($name) = @_;
    $name = matrix_decode_valid_utf8($name) if $name =~ /[^\x00-\x7f]/;
    return matrix_irc_casefold(undef,$name);
}

sub netbar_mute_index {
    %mute_candidates = ();
    for my $key (keys %muted_channels) {
        my (undef,$name) = split /\0/, $key, 2;
        next unless defined $name;
        push @{$mute_candidates{netbar_mute_bucket($name)}}, $key;
    }
}

sub netbar_channel_settings_load {
    %muted_channels = netbar_saved_channel_keys(
        Irssi::settings_get_str('network_statusbars_muted_channels'));
    netbar_mute_index();
    %pinned_channels = netbar_saved_channel_keys(
        Irssi::settings_get_str('matrix_pinned_channels'));
    my $now = time();
    %timed_mute_until = ();
    for my $record (split /,/, Irssi::settings_get_str('matrix_timed_mutes') // '') {
        next unless $record =~ /\A([0-9]{1,14}(?:\.[0-9]{1,6})?)=(.+)\z/;
        my ($deadline, $token) = ($1, $2);
        next if $deadline <= $now;
        my %keys = netbar_saved_channel_keys($token);
        $timed_mute_until{$_} = $deadline for keys %keys;
    }
}

sub netbar_store_mute_deadlines {
    my $raw = join(',', map { $timed_mute_until{$_} . '=' . matrix_key_token($_) }
        sort keys %timed_mute_until);
    matrix_setting_str('matrix_timed_mutes', $raw);
}

# Reuse the one-second clock to retire badges on idle channels. The message
# path also checks the actual deadline, so a busy event loop cannot extend it.
sub netbar_expire_timed_mutes {
    return unless %timed_mute_until;
    my $now = time();
    my @expired = grep { $timed_mute_until{$_} <= $now } keys %timed_mute_until;
    return unless @expired;
    delete @timed_mute_until{@expired};
    netbar_store_mute_deadlines();
    netbar_schedule_refresh();
}

sub netbar_muted_channels_save {
    netbar_mute_index();
    my $raw = join(',', map { matrix_key_token($_) } sort keys %muted_channels);
    matrix_setting_str('network_statusbars_muted_channels', $raw);
    netbar_store_mute_deadlines();


}

sub netbar_channel_is_muted {
    my ($server, $channel_name, $permanent_only) = @_;
    return 0 unless %muted_channels || (!$permanent_only && %timed_mute_until);
    my $key = netbar_channel_key($server, $channel_name);
    return 0 unless length $key;
    unless ($permanent_only) {
        return 1 if $muted_channels{$key};
        return 1 if $timed_mute_until{$key} && $timed_mute_until{$key} > time();
    }
    return 0 unless %muted_channels;
    my $found = $muted_channels{$key} ? 1 : 0;
    my $matches = $mute_candidates{netbar_mute_bucket($channel_name)} or return $found;
    my $changed = 0;
    my $tag = lc(netbar_server_tag($server));
    my $chatnet = lc($server->{chatnet} // '');
    # Old releases keyed mutes by chatnet. Migrate a different chatnet label
    # only when it resolves to exactly one connection and is not another tag.
    my @same_chatnet = grep { lc($_->{chatnet} // '') eq $chatnet } Irssi::servers();
    my $legacy_unique = length($chatnet) && @same_chatnet == 1
        && !Irssi::server_find_tag($chatnet);
    for my $old_key (@$matches) {
        my ($old_tag, $old_channel) = split /\0/, $old_key, 2;
        next unless $old_tag eq $tag || ($legacy_unique && $old_tag eq $chatnet);
        next unless matrix_irc_casefold($server, matrix_decode_valid_utf8($old_channel))
            eq matrix_irc_casefold($server, matrix_decode_valid_utf8($channel_name));
        next if $old_key eq $key;
        delete $muted_channels{$old_key};
        $changed = $found = 1;
    }
    if ($changed) {
        $muted_channels{$key} = 1;
        netbar_mute_index();
    }
    return $found;
}

sub netbar_channel_is_current {
    my ($channel) = @_;
    return 0 unless $channel;

    my $window = eval { $channel->window() };
    my $active_window = Irssi::active_win();
    return 0 unless $window && $active_window;
    return 0 unless defined $window->{refnum} && defined $active_window->{refnum};
    return 0 unless int($window->{refnum}) == int($active_window->{refnum});

    return 0 if matrix_window_scrolled($window);
    return eval { $channel->is_active() } ? 1 : 0;
}

sub netbar_clear_channel_activity {
    my ($channel) = @_;
    return unless $channel && $channel->{server} && defined $channel->{name};

    my $key = netbar_channel_key($channel->{server}, $channel->{name});
    if (length $key) {
        delete $message_activity{$key};
        delete $nick_attention{$key};
        delete $channel_unread_count{$key};
        matrix_mentions_clear($key);
    }
}

sub netbar_clear_current_channel_activity {
    return if $matrix_mention_jump;
    my $window = Irssi::active_win();
    return unless $window;
    return if matrix_window_scrolled($window);

    my $item = $window->{active};
    return unless $item && $item->{server} && defined $item->{name};

    my $type = uc($item->{type} // '');
    return unless $type eq 'CHANNEL' || ref($item) =~ /Channel/i;

    netbar_clear_channel_activity($item);
}

sub netbar_find_message_channel {
    my ($server, $target) = @_;
    return undef unless $server && defined $target && length $target;

    my $channel = eval { $server->channel_find($target) };
    return $channel if $channel;

    # Some IRCds include a channel-status prefix in the target, e.g. @#chan.
    my $stripped = $target;
    $stripped =~ s/^[~@%+]//;
    return undef if $stripped eq $target;

    return eval { $server->channel_find($stripped) };
}

sub netbar_message_mentions_own_nick {
    my ($server, $message) = @_;
    return 0 unless $server && defined $message;

    my $nick = defined($server->{nick}) ? $server->{nick} : '';
    return 0 unless length $nick;

    # IRC nickname characters are treated as part of a nick. This avoids
    # colouring the number for a longer word which only contains the nick.
    my $quoted = quotemeta(matrix_irc_casefold($server, $nick));
    $message = matrix_irc_casefold($server, $message);
    return $message =~
        /(?<![A-Za-z0-9_\-\[\]\\`^{}|~])$quoted(?![A-Za-z0-9_\-\[\]\\`^{}|~])/
        ? 1 : 0;
}

sub netbar_away_session_key {
    my ($server) = @_;
    my $tag = netbar_server_tag($server);
    return length($tag) ? lc($tag) : '';
}

sub netbar_away_server_is_active {
    my ($server) = @_;
    return ($server && $server->{usermode_away}) ? 1 : 0;
}

# Preserve AUTO-AWAY ownership and the in-memory mention journal only across a
# short /SCRIPT RELOAD in this same Irssi process. The server object identity,
# current AWAY state and reason are checked before ownership is restored, so a
# later manual AWAY cannot be mistaken for one created by MATRIX.
sub netbar_capture_reload_state {
    my %sessions;

    for my $server (netbar_away_connected_servers()) {
        my $key = netbar_away_session_key($server);
        next unless length $key;
        my $tag = netbar_server_tag($server);
        next unless exists($auto_away_servers{$key})
            || exists($matrix_away_confirmed{$key})
            || exists($away_mention_sessions{$key})
            || @{$oper_who_wire_queue{$tag} || []}
            || $oper_who_wire_desynced{$tag};

        $sessions{$key} = {
            server_identity => matrix_connection_identity($server),
            away_active     => netbar_away_server_is_active($server) ? 1 : 0,
            away_reason     => netbar_away_reason_for_server($server),
            auto_present    => exists($auto_away_servers{$key}) ? 1 : 0,
            auto_owned_at   => $auto_away_servers{$key},
            mention_state   => $away_mention_sessions{$key},
            # Data-only tombstones: late replies must not enter the next
            # instance's collector. No callback or timer crosses unload.
            who_queue       => [map { +{%$_} } @{$oper_who_wire_queue{$tag} || []}],
            who_desynced    => $oper_who_wire_desynced{$tag} ? 1 : 0,
        };
    }

    $Irssi::MATRIX_NETBAR_RELOAD_STATE = keys(%sessions) ? {
        format      => 1,
        captured_at => time(),
        sessions    => \%sessions,
    } : undef;
}

sub netbar_restore_reload_state {
    my $snapshot = $Irssi::MATRIX_NETBAR_RELOAD_STATE;
    undef $Irssi::MATRIX_NETBAR_RELOAD_STATE;
    return 0 unless ref($snapshot) eq 'HASH'
        && int($snapshot->{format} // 0) == 1
        && ref($snapshot->{sessions}) eq 'HASH';

    # Normal reload is effectively immediate. Refuse stale state from an old
    # unload even if the same server object somehow remains alive.
    my $age = time() - ($snapshot->{captured_at} // 0);
    my $expired = $age < 0 || $age > 300;

    my $restored = 0;
    for my $server (netbar_away_connected_servers()) {
        my $key = netbar_away_session_key($server);
        next unless length($key) && exists($snapshot->{sessions}{$key});

        my $saved = $snapshot->{sessions}{$key};
        next unless ref($saved) eq 'HASH';
        next unless ($saved->{server_identity} // '') eq matrix_connection_identity($server);
        my $tag = netbar_server_tag($server);
        # No collector or timeout survives reload. If a manual request
        # follows the old collector, never suppress its unlabelled rows.
        if ($saved->{who_desynced}
            || (@{$saved->{who_queue} || []} > 1 && $saved->{who_queue}[0]{owned})
            || ($expired && @{$saved->{who_queue} || []})) {
            $oper_who_wire_desynced{$tag} = 1;
        }
        elsif (ref($saved->{who_queue}) eq 'ARRAY' && @{$saved->{who_queue}}) {
            $oper_who_wire_queue{$tag} = [map { +{%$_} } @{$saved->{who_queue}}];
        }
        next if $expired;
        next unless $saved->{away_active}
            && netbar_away_server_is_active($server);

        my $saved_reason = $saved->{away_reason} // '';
        if (length($saved_reason) && !length($server->{away_reason} // '')) {
            $matrix_away_confirmed{$key} = {
                connection => matrix_connection_identity($server), reason => $saved_reason,
            };
        }
        my $current_reason = netbar_away_reason_for_server($server);
        my $same_reason = $saved_reason eq $current_reason;

        if ($saved->{auto_present} && $same_reason) {
            $auto_away_servers{$key} = $saved->{auto_owned_at} || time();
        }
        if (ref($saved->{mention_state}) eq 'HASH') {
            $away_mention_sessions{$key} = $saved->{mention_state};
        }
        $restored++;
    }
    return $restored;
}


sub matrix_wire_limit {
    my ($text, $limit) = @_;
    return '' if $limit <= 0;
    my $bytes = !utf8::is_utf8($text);
    my $value = matrix_decode_valid_utf8($text);
    my $out = '';
    for my $char (split //, substr($value, 0, $limit)) {
        my $wire = $char;
        utf8::encode($wire) if utf8::is_utf8($wire);
        last if length($wire) > $limit;
        $limit -= length($wire);
        $out .= $char;
    }
    utf8::encode($out) if $bytes && utf8::is_utf8($out);
    return $out;
}

sub netbar_away_clean_plain_text {
    my ($text) = @_;
    $text = '' unless defined $text;

    # Irssi can pass a valid UTF-8 IRC line as an unflagged byte string.  The
    # old C1 filter then removed continuation bytes in the 0x80..0x9f range,
    # corrupting Polish characters such as ś, ć, ż, ó and ł. Decode only when
    # the complete byte string is valid UTF-8; already-decoded strings remain
    # untouched, and malformed/legacy byte strings retain the defensive path.
    if (!utf8::is_utf8($text) && length($text)) {
        my $bytes = $text;
        my $decoded = eval { decode('UTF-8', $bytes, FB_CROAK) };
        $text = $decoded if defined $decoded && !$@;
    }

    # Never allow IRC/terminal controls or line breaks from a remote message or
    # an AWAY reason to enter NOTICE commands or the local Status report. Once a
    # valid UTF-8 byte string has been decoded, this removes Unicode C0/C1 code
    # points rather than bytes belonging to a multibyte Polish character.
    $text =~ s/[\x00-\x1f\x7f-\x9f]//g;
    $text =~ s/\s+/ /g;
    $text =~ s/^\s+|\s+$//g;
    return $text;
}

sub netbar_away_status_text {
    my ($text) = @_;
    $text = netbar_away_clean_plain_text($text);
    $text =~ s/%/%%/g;
    return $text;
}

sub netbar_away_reason_for_server {
    my ($server) = @_;
    return '' unless $server;
    my $cached = $matrix_away_confirmed{netbar_away_session_key($server)};
    return $cached->{reason} if $cached && $server->{usermode_away}
        && $cached->{connection} eq matrix_connection_identity($server);
    return netbar_away_clean_plain_text($server->{away_reason} // '');
}

sub netbar_away_session_for_server {
    my ($server, $create) = @_;
    return undef unless $server;

    my $key = netbar_away_session_key($server);
    return undef unless length $key;

    if ($create && !exists $away_mention_sessions{$key}) {
        $away_mention_sessions{$key} = {
            tag                 => netbar_server_tag($server),
            network             => netbar_network_name_for_server($server),
            started_at          => time(),
            reason              => netbar_away_reason_for_server($server),
            entries             => [],
            senders             => {},
            notice_times        => [],
            overflow_count      => 0,
            notices_suppressed  => 0,
            mass_active         => 0,
            mass_started_at     => 0,
            mass_recent_senders => {},
            mass_unique_seen    => {},
            mass_unique_count   => 0,
            mass_message_count  => 0,
            mass_identity_overflow => 0,
            mass_channels       => {},
        };
    }

    my $state = $away_mention_sessions{$key};
    if ($state) {
        $state->{tag} = netbar_server_tag($server);
        $state->{network} = netbar_network_name_for_server($server);
        $state->{reason} = netbar_away_reason_for_server($server);
    }
    return $state;
}

sub netbar_away_sender_key {
    my ($nick, $server) = @_;
    return matrix_irc_casefold($server, $nick);
}

sub netbar_away_setting_seconds {
    my ($name, $fallback) = @_;
    my $milliseconds = Irssi::settings_get_time($name);
    return $milliseconds > 0 ? $milliseconds / 1000 : $fallback;
}

sub netbar_away_mark_sender_spam {
    my ($state, $sender_key, $sender) = @_;
    return unless $state && defined($sender_key) && length($sender_key) && $sender;
    return if $sender->{spam};

    $sender->{spam} = 1;
    $sender->{recent} = [];

    # A spammer must never have message contents disclosed in the return report,
    # including lines received before the threshold was crossed.
    my $entries = $state->{entries} || [];
    @$entries = grep {
        ($_->{sender_key} // '') ne $sender_key
    } @$entries;
    if (my $pm=$state->{pm_entries}) {
        @$pm=grep { $_->{sender_key} ne $sender_key } @$pm;
    }
}


sub netbar_away_prune_senders {
    my ($state, $now) = @_;
    return unless $state;
    $now = time() unless defined $now;

    my $ttl = netbar_away_setting_seconds(
        'network_statusbars_away_sender_ttl',
        21600,
    );
    my $senders = ($state->{senders} ||= {});
    for my $key (keys %$senders) {
        delete $senders->{$key}
            if ($senders->{$key}{last_at} // 0) < $now - $ttl;
    }
}

sub netbar_away_sender_limit {
    my $limit = Irssi::settings_get_int(
        'network_statusbars_away_sender_limit'
    );
    $limit = 256 if !defined($limit) || $limit < 16;
    $limit = 4096 if $limit > 4096;
    return $limit;
}

sub matrix_away_text {
    my ($kind)=@_;
    my $text=netbar_away_clean_plain_text(Irssi::settings_get_str('matrix_away_'.$kind));
    return $text if length $text;
    return $kind eq 'reason' ? 'Away' : "I'm currently away.";
}
sub matrix_away_write {
    my ($kind,$value)=@_;
    return 0 unless $kind eq 'reason' || $kind eq 'reply';
    return 0 if !defined($value) || $value =~ /[\x00-\x1f\x7f]/;
    my $text = netbar_away_clean_plain_text($value);
    utf8::encode($text) if utf8::is_utf8($text);
    return 0 if length($text)>220;
    matrix_setting_str('matrix_away_'.$kind,$text);
    my $actual=Irssi::settings_get_str('matrix_away_'.$kind) // '';
    utf8::encode($actual) if utf8::is_utf8($actual);
    return $text eq $actual;
}

sub netbar_away_send_notice {
    my ($server, $state, $sender) = @_;
    return unless $server && $server->{connected} && $state && $sender;
    return unless Irssi::settings_get_bool(
        'network_statusbars_away_notice_enabled'
    );
    return if $state->{mass_active};
    return if $sender->{spam};

    my $nick = $sender->{nick} // '';
    return unless length($nick);
    return if $nick =~ /[\r\n\x00-\x1f\x7f-\x9f]/;
    return unless $nick =~ /\A[^\s,:]+\z/;
    return if eval { $server->ischannel($nick) };

    my $now = time();
    return if ($sender->{notice_until} // 0) > $now;

    my $burst_window = netbar_away_setting_seconds(
        'network_statusbars_away_notice_burst_window',
        60,
    );
    my $burst_limit = Irssi::settings_get_int(
        'network_statusbars_away_notice_burst_limit'
    );
    $burst_limit = 10 if !defined($burst_limit) || $burst_limit < 1;

    my $notice_times = ($state->{notice_times} ||= []);
    @$notice_times = grep { $_ >= $now - $burst_window } @$notice_times;
    if (@$notice_times >= $burst_limit) {
        $state->{notices_suppressed}++;
        return;
    }

    my $notice = matrix_away_text('reply');
    if (Irssi::settings_get_bool(
        'network_statusbars_away_notice_include_reason'
    )) {
        my $reason = netbar_away_reason_for_server($server);
        $reason = matrix_wire_limit($reason, 220);
        $reason =~ s/[.!?]+$//;
        $reason = netbar_away_clean_plain_text($reason);
        $notice .= ' Reason: '.$reason
            if length($reason) && lc($reason) ne 'away' && $notice ne $reason;
    }
    $notice = netbar_away_clean_plain_text($notice);
    my $prefix = 'NOTICE ' . $nick . ' :';
    utf8::encode($prefix) if utf8::is_utf8($prefix);
    $notice = matrix_wire_limit($notice, 510 - length($prefix));
    return unless length $notice;

    my $ok = eval {
        $server->send_raw('NOTICE ' . $nick . ' :' . $notice);
        1;
    };
    return unless $ok;

    push @$notice_times, $now;
    my $interval = netbar_away_setting_seconds(
        'network_statusbars_away_notice_interval',
        3600,
    );
    $sender->{notice_until} = $now + $interval;
}

sub netbar_away_activate_mass_spam {
    my ($state, $now) = @_;
    return unless $state;
    return if $state->{mass_active};

    my $recent = $state->{mass_recent_senders} || {};
    my %seen = map { $_ => 1 } keys %$recent;
    my %channels;
    my $messages = 0;

    for my $item (values %$recent) {
        next unless $item;
        $messages += int($item->{count} // 0);
        $channels{$_} = 1 for keys %{ $item->{channels} || {} };
    }

    $state->{mass_active}        = 1;
    $state->{mass_started_at}    = $now;
    $state->{mass_unique_seen}   = \%seen;
    $state->{mass_unique_count}  = scalar keys %seen;
    $state->{mass_message_count} = $messages;
    $state->{mass_channels}      = \%channels;

    # Once a many-sender attack is detected, discard every previously stored
    # message body and per-sender report. From this point onward only aggregate
    # counters are retained, so thousands of nicks cannot create thousands of
    # report lines or outgoing NOTICE replies.
    delete $state->{pm_entries};
    $state->{entries} = [];
    $state->{senders} = {};
    $state->{notice_times} = [];
    $state->{overflow_count} = 0;
    $state->{notices_suppressed} = 0;
    $state->{mass_recent_senders} = {};
}

sub netbar_away_record_mass_spam_mention {
    my ($state, $sender_key, $channel_name) = @_;
    return unless $state && $state->{mass_active};

    $state->{mass_message_count}++;
    my $seen = ($state->{mass_unique_seen} ||= {});
    if (!$seen->{$sender_key}) {
        if (scalar(keys %$seen) < netbar_away_sender_limit()) {
            $seen->{$sender_key} = 1;
            $state->{mass_unique_count}++;
        }
        else {
            $state->{mass_identity_overflow}++;
        }
    }
    $state->{mass_channels}{$channel_name} = 1
        if defined($channel_name) && length($channel_name);
}

sub netbar_away_track_mass_spam_window {
    my ($state, $sender_key, $channel_name, $now) = @_;
    return 0 unless $state && defined($sender_key) && length($sender_key);

    my $window = netbar_away_setting_seconds(
        'network_statusbars_away_mass_window',
        10,
    );
    my $limit = Irssi::settings_get_int(
        'network_statusbars_away_mass_unique_limit'
    );
    $limit = 20 if !defined($limit) || $limit < 2;

    my $recent = ($state->{mass_recent_senders} ||= {});
    my $cutoff = $now - $window;
    for my $key (keys %$recent) {
        delete $recent->{$key}
            if ($recent->{$key}{last_at} // 0) < $cutoff;
    }

    my $item = ($recent->{$sender_key} ||= {
        last_at  => $now,
        count    => 0,
        channels => {},
    });
    $item->{last_at} = $now;
    $item->{count}++;
    $item->{channels}{$channel_name} = 1
        if defined($channel_name) && length($channel_name);

    if (scalar(keys %$recent) >= $limit) {
        netbar_away_activate_mass_spam($state, $now);
        return 1;
    }
    return 0;
}

# PMs use the same per-sender cooldown and connection burst limit as
# public mentions, but do not contribute to channel mention spam counts.
sub matrix_away_private {
    my ($server,$nick,$message,$unread)=@_;
    return unless defined $message && length $message && $message !~ /\x01/;
    return if $nick =~ /\A(?:NickServ|ChanServ|AuthServ|OperServ|MemoServ|HostServ|BotServ|NS|CS|SASL)(?:\@|\z)/i;
    return if $nick =~ /[\x00-\x20\x7f,:!*?\@]/ || $server->ischannel($nick);
    my $reply=Irssi::settings_get_bool('matrix_away_pm_notice')
        && Irssi::settings_get_bool('network_statusbars_away_notice_enabled');
    my $record=$unread && Irssi::settings_get_bool('matrix_away_pm_report');
    return unless $reply || $record;
    my $state=netbar_away_session_for_server($server,1);
    return unless $state && !$state->{mass_active};
    my $k=netbar_away_sender_key($nick,$server);
    my $now=time();
    my $senders=$state->{senders};
    return if $senders->{$k} && $senders->{$k}{spam};
    if ($record) {
        my $entries=($state->{pm_entries} ||= []);
        my $max=Irssi::settings_get_int('network_statusbars_away_report_max_lines');
        $max=200 if $max < 1;
        $max=1000 if $max > 1000;
        if (@$entries >= $max) {
            $state->{pm_overflow}++;
        } else {
            # No native objects in the journal. Reading and receiving again
            # creates a new unread record, so old messages cannot reappear.
            my $token=($unread->{away_token} //= $k."\0".++$state->{pm_seq});
            my $text=Irssi::settings_get_bool('network_statusbars_away_store_message_text')
                ? netbar_away_clean_plain_text($message) : '';
            push @$entries,{token=>$token,time=>$now,nick=>$nick,sender_key=>$k,message=>$text};
        }
    }
    return unless $reply;
    if (!exists $senders->{$k} && keys(%$senders)>=netbar_away_sender_limit()) {
        netbar_away_prune_senders($state,$now);
        return if keys(%$senders)>=netbar_away_sender_limit();
    }
    my $sender=($senders->{$k} ||= {nick=>$nick,count=>0,recent=>[],channels=>{},first_at=>$now});
    $sender->{last_at}=$now;
    $sender->{nick}=$nick;
    netbar_away_send_notice($server,$state,$sender);
}
sub matrix_away_pm_summary {
    my ($state,$network)=@_;
    return unless Irssi::settings_get_bool('matrix_away_pm_report');
    return unless @{$state->{pm_entries} || []};
    my %unread=map { $_->{away_token}=>1 } grep { defined $_->{away_token}
        && lc($_->{tag} // '') eq lc($state->{tag} // '') } matrix_pm_unread_records();
    my @pm=grep { $unread{$_->{token}} } @{$state->{pm_entries}};
    return unless @pm || $state->{pm_overflow};
    # A PM stays unread in its query. This summary must not blink Status.
    netbar_away_status_print('[AWAY] '.$network.' | Unread PMs while away');
    my $show=Irssi::settings_get_bool('network_statusbars_away_store_message_text');
    for my $p (@pm) {
        my $clock=strftime('%H:%M:%S',localtime(int($p->{time})));
        my $name=netbar_away_status_text($p->{nick});
        my $text=$show ? netbar_away_status_text($p->{message}) : '';
        netbar_away_status_print('['.$clock.'] PM '.$name.(length($text) ? ' | '.$text : ''));
    }
    netbar_away_status_print('[AWAY] PM report limit reached. See Inbox for remaining queries.')
        if $state->{pm_overflow};
}

sub netbar_away_record_mention {
    my ($server, $message, $nick, $channel_name) = @_;
    return unless netbar_away_server_is_active($server);
    return unless defined($nick) && length($nick);
    return unless defined($channel_name) && length($channel_name);

    my $own_nick = $server->{nick} // '';
    return if length($own_nick) && matrix_irc_casefold($server, $nick) eq matrix_irc_casefold($server, $own_nick);

    my $state = netbar_away_session_for_server($server, 1);
    return unless $state;

    my $now = time();
    my $sender_key = netbar_away_sender_key($nick, $server);
    return unless length $sender_key;

    if ($state->{mass_active}) {
        netbar_away_record_mass_spam_mention(
            $state, $sender_key, $channel_name,
        );
        return;
    }

    if (netbar_away_track_mass_spam_window(
        $state, $sender_key, $channel_name, $now,
    )) {
        return;
    }

    netbar_away_prune_senders($state, $now);
    my $senders = ($state->{senders} ||= {});
    if (!exists($senders->{$sender_key})
        && scalar(keys %$senders) >= netbar_away_sender_limit()) {
        $state->{overflow_count}++;
        return;
    }

    my $sender = ($senders->{$sender_key} ||= {
        nick         => $nick,
        count        => 0,
        recent       => [],
        channels     => {},
        first_at     => $now,
        last_at      => $now,
        notice_until => 0,
        spam         => 0,
    });

    $sender->{nick} = $nick;
    $sender->{count}++;
    $sender->{last_at} = $now;
    $sender->{channels}{$channel_name} = 1;
    return if $sender->{spam};

    my $spam_window = netbar_away_setting_seconds(
        'network_statusbars_away_spam_window', 60,
    );
    my $recent = ($sender->{recent} ||= []);
    @$recent = grep { $_ >= $now - $spam_window } @$recent;
    push @$recent, $now;

    my $spam_limit = Irssi::settings_get_int(
        'network_statusbars_away_spam_limit'
    );
    $spam_limit = 5 if !defined($spam_limit) || $spam_limit < 1;

    my $total_limit = Irssi::settings_get_int(
        'network_statusbars_away_spam_total_limit'
    );
    $total_limit = 20 if !defined($total_limit) || $total_limit < 1;

    if (!$sender->{spam}
        && (@$recent >= $spam_limit || $sender->{count} >= $total_limit)) {
        netbar_away_mark_sender_spam($state, $sender_key, $sender);
    }

    if (!$sender->{spam}) {
        my $max_lines = Irssi::settings_get_int(
            'network_statusbars_away_report_max_lines'
        );
        $max_lines = 200 if !defined($max_lines) || $max_lines < 1;
        $max_lines = 1000 if $max_lines > 1000;

        my $entries = ($state->{entries} ||= []);
        if (@$entries < $max_lines) {
            my $stored_message = Irssi::settings_get_bool(
                'network_statusbars_away_store_message_text'
            ) ? netbar_away_clean_plain_text($message) : '';
            push @$entries, {
                time       => $now,
                sender_key => $sender_key,
                nick       => $nick,
                channel    => $channel_name,
                message    => $stored_message,
            };
        }
        else {
            $state->{overflow_count}++;
        }

        # A standalone mention anywhere in the line is considered directed at
        # us. Per-sender cooldown and global burst protection prevent NOTICE
        # loops or floods while still covering "hi, mxl are you there?".
        netbar_away_send_notice($server, $state, $sender);
    }
}

sub netbar_away_status_print {
    my ($line) = @_;
    $line = '' unless defined $line;

    # print text is synchronous in Irssi. Silence the generic Status hook while
    # this script prints command feedback or a report line; report_session marks
    # the correct network explicitly before printing its first line.
    $status_attention_suppression_depth++;
    my $window = eval { Irssi::window_find_refnum(1) };
    if ($window) {
        $window->print($line, Irssi::MSGLEVEL_CLIENTNOTICE());
    }
    else {
        Irssi::print($line, Irssi::MSGLEVEL_CLIENTNOTICE());
    }
    $status_attention_suppression_depth--
        if $status_attention_suppression_depth > 0;
}

sub netbar_away_report_session {
    my ($state, $server) = @_;
    return unless $state;
    my $label = sub {
        my ($name) = @_;
        return $matrix_hidden_label if $server
            && exists $matrix_hidden_channels{netbar_channel_key($server,$name)};
        return netbar_away_status_text($name);
    };

    my $network = netbar_away_status_text(
        $state->{network} || $state->{tag} || 'network'
    );

    if ($state->{mass_active}) {
        my $unique = int($state->{mass_unique_count} // 0);
        my $messages = int($state->{mass_message_count} // 0);
        my $identity_overflow = int($state->{mass_identity_overflow} // 0);
        my @channels = sort keys %{ $state->{mass_channels} || {} };
        my $channel_count = scalar @channels;
        my @shown = @channels > 5 ? @channels[0 .. 4] : @channels;
        my $where = @shown
            ? join(', ', map { $label->($_) } @shown)
            : '?';
        $where .= ' +' . ($channel_count - @shown)
            if $channel_count > @shown;

        netbar_mark_status_attention($state->{tag} || $state->{network});
        netbar_away_status_print(
            '[AWAY] ' . $network
            . ': mass mention spam detected from at least ' . $unique
            . ' distinct nicknames'
            . ($identity_overflow ? ' (tracking limit reached)' : '')
            . ' (' . $messages . ' messages) on '
            . $where
            . '; message text was not stored and automatic NOTICE replies were paused.'
        );
        return;
    }

    matrix_away_pm_summary($state,$network);
    my @entries = sort {
        ($a->{time} // 0) <=> ($b->{time} // 0)
    } @{ $state->{entries} || [] };
    my @spammers = sort {
        lc($a->{nick} // '') cmp lc($b->{nick} // '')
    } grep {
        $_->{spam}
    } values %{ $state->{senders} || {} };

    return unless @entries || @spammers
        || ($state->{overflow_count} // 0) > 0
        || ($state->{notices_suppressed} // 0) > 0;

    netbar_mark_status_attention($state->{tag} || $state->{network});
    netbar_away_status_print(
        '[AWAY] ' . $network . ': mentions while away:'
    );

    for my $entry (@entries) {
        my $clock = strftime('%H:%M:%S', localtime(int($entry->{time} // time())));
        my $nick = netbar_away_status_text($entry->{nick} // '?');
        my $channel = $label->($entry->{channel} // '?');
        my $message = netbar_away_status_text($entry->{message} // '');
        my $detail = length($message)
            ? ': ' . $message
            : ' (message text was not stored)';
        netbar_away_status_print(
            '[' . $clock . '] ' . $nick . ' on ' . $channel . $detail
        );
    }

    for my $sender (@spammers) {
        my $nick = netbar_away_status_text($sender->{nick} // '?');
        my @channels = sort keys %{ $sender->{channels} || {} };
        my $channels = @channels
            ? join(', ', map { $label->($_) } @channels)
            : '?';
        my $count = int($sender->{count} // 0);
        netbar_away_status_print(
            '[AWAY] ' . $network . ': spam from ' . $nick . ' on '
            . $channels . ' (' . $count . ' mention messages).'
        );
    }

    if (($state->{overflow_count} // 0) > 0) {
        netbar_away_status_print(
            '[AWAY] ' . $network . ': memory protection skipped '
            . int($state->{overflow_count})
            . ' excess mentions; their text was not retained.'
        );
    }

    if (($state->{notices_suppressed} // 0) > 0) {
        netbar_away_status_print(
            '[AWAY] ' . $network . ': flood protection suppressed '
            . int($state->{notices_suppressed})
            . ' automatic NOTICE replies.'
        );
    }
}

sub netbar_away_connected_servers {
    return grep { $_ && $_->{connected} } Irssi::servers();
}

sub netbar_away_server_label {
    my ($server) = @_;
    return '?' unless $server;
    return netbar_away_status_text(
        netbar_network_name_for_server($server)
            || netbar_server_tag($server)
            || '?'
    );
}

sub netbar_away_parse_command {
    my ($data) = @_;
    $data = netbar_away_clean_plain_text($data // '');
    $data = matrix_wire_limit($data, 220);

    return ('off', '') if lc($data) eq 'off';
    return ('set', length($data) ? $data : 'Away');
}

# Server numerics are ordered per connection. Multiple manual commands may
# arrive before the first acknowledgement. A newer manual intent always wins.
sub matrix_away_queue {
    my ($server) = @_;
    my $key = netbar_away_session_key($server);
    my $conn = matrix_connection_identity($server);
    my $queue = $matrix_away_pending{$key} ||= [];
    my $now = time();
    @$queue = grep { $_->{connection} eq $conn && $now - $_->{at} < 25 } @$queue;
    return $queue;
}

sub matrix_away_record_sent {
    my ($server, $reason, $automatic) = @_;
    my $key = netbar_away_session_key($server);
    my $queue = matrix_away_queue($server);
    if (!$automatic) {
        delete $auto_away_servers{$key};
        $_->{superseded} = 1 for @$queue;
    }
    # Bound retained command data even on a silent connection.
    shift @$queue while @$queue >= 32;
    push @$queue, { connection => matrix_connection_identity($server),
        reason => $reason, automatic => $automatic, at => time() };
}

sub matrix_away_reply {
    my ($server, $data) = @_;
    return unless $server && $server->{connected};
    my $event = Irssi::signal_get_emitted() // '';
    my $set = $event eq 'event 306';
    my $clear = $event eq 'event 305';
    return unless $set || $clear || ($data // '') =~ /^\S+\s+AWAY(?:\s|$)/i;
    my $key = netbar_away_session_key($server);
    my $queue = matrix_away_queue($server);
    my $req = shift @$queue;
    if (!$set && !$clear) {
        netbar_away_status_print('[AWAY] Request rejected on ' . netbar_away_server_label($server))
            if $req && !$req->{superseded};
        return;
    }
    delete $auto_away_servers{$key};
    delete $matrix_away_confirmed{$key};
    if ($set && $req && !$req->{superseded} && length($req->{reason})) {
        $matrix_away_confirmed{$key} = {
            connection => $req->{connection}, reason => $req->{reason},
        };
        if ($req->{automatic} && !@$queue) {
            $auto_away_servers{$key} = time();
            if ($req->{cancel} || !Irssi::settings_get_bool('network_statusbars_auto_away_enabled')) {
                netbar_away_send_clear($server);
            }
        }
        netbar_away_session_for_server($server, 1);
    }
    netbar_schedule_refresh();
}
sub netbar_away_send_set {
    my ($server, $reason, $automatic, $sent_reason) = @_;
    return 0 unless $server && $server->{connected};

    $reason = netbar_away_clean_plain_text($reason // 'Away');
    $reason = 'Away' unless length $reason;
    my $limit = eval { $server->isupport('AWAYLEN') } // '';
    $limit = 220 unless $limit =~ /\A[1-9]\d{0,3}\z/ && $limit < 220;
    $reason = matrix_wire_limit($reason, $limit);
    return 0 unless length $reason;

    # The server normally echoes an AWAY acknowledgement into Status. It is
    # command feedback, not unread traffic, so keep the matching network quiet
    # briefly. A later return report bypasses this guard and marks itself.
    netbar_quiet_status_attention_for_server($server, 4);
    my $ok = eval {
        $server->send_raw('AWAY :' . $reason);
        1;
    };
    matrix_away_record_sent($server, $reason, $automatic) if $ok;
    $$sent_reason = $reason if $ok && ref($sent_reason) eq "SCALAR";
    return $ok ? 1 : 0;
}

sub netbar_away_send_clear {
    my ($server) = @_;
    return 0 unless $server && $server->{connected};

    netbar_quiet_status_attention_for_server($server, 4);
    my $ok = eval {
        $server->send_raw('AWAY');
        1;
    } ? 1 : 0;

    matrix_away_record_sent($server, '', 0) if $ok;
    return $ok;
}

sub netbar_command_global_away {
    my ($data, $server, $witem) = @_;
    my ($mode, $reason) = netbar_away_parse_command($data);

    my @servers = netbar_away_connected_servers();
    if (!@servers) {
        netbar_away_status_print('[GAWAY] No connected networks.');
        return;
    }

    my @networks;
    my $sent = 0;
    if ($mode eq 'off') {
        # Explicitly returning from AWAY counts as present activity, otherwise an
        # already-expired idle timer could immediately set automatic AWAY again.
        $last_channel_activity_at = time();

        for my $srv (@servers) {
            next unless netbar_away_send_clear($srv);
            $sent++;
            push @networks, netbar_away_server_label($srv);
        }
    }
    else {
        for my $srv (@servers) {
            # A manual /gaway always takes ownership from the idle automation.
            my $actual;
            next unless netbar_away_send_set($srv, $reason, 0, \$actual);
            $sent++;
            push @networks, netbar_away_server_label($srv) . ' - ' . netbar_away_status_text($actual);
        }
    }

    if (!$sent) {
        netbar_away_status_print('[GAWAY] Failed to send the AWAY command.');
        return;
    }

    my $network_list = join(', ', @networks);
    if ($mode eq 'off') {
        netbar_away_status_print(
            '[GAWAY] Requested AWAY removal on ' . $sent . ' networks: '
            . $network_list
        );
    }
    else {
        netbar_away_status_print(
            '[GAWAY] Requested AWAY on ' . $sent . ' networks: '
            . $network_list
        );
    }
}

sub netbar_command_single_away {
    my ($data, $server, $witem) = @_;

    # This handler runs before Irssi's built-in /away implementation. The custom
    # syntax is intentionally simple: /away [reason] and /away off.
    Irssi::signal_stop();

    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;

    # Preserve useful compatibility with the native flags.
    if ($data =~ s/^-all(?:\s+|$)//i) {
        netbar_command_global_away($data, $server, $witem);
        return;
    }
    $data =~ s/^-one(?:\s+|$)//i;

    $server ||= $witem->{server} if $witem && $witem->{server};
    $server ||= Irssi::active_server();
    if (!$server || !$server->{connected}) {
        netbar_away_status_print('[AWAY] No active connected network.');
        return;
    }

    my ($mode, $reason) = netbar_away_parse_command($data);
    my $network = netbar_away_server_label($server);

    if ($mode eq 'off') {
        $last_channel_activity_at = time();
        if (netbar_away_send_clear($server)) {
            netbar_away_status_print(
                '[AWAY] Requested AWAY removal on ' . $network . '.'
            );
        }
        else {
            netbar_away_status_print(
                '[AWAY] Failed to clear AWAY on ' . $network . '.'
            );
        }
        return;
    }

    if (netbar_away_send_set($server, $reason, 0, \$reason)) {
        netbar_away_status_print(
            '[AWAY] Requested AWAY on ' . $network . ' - '
            . netbar_away_status_text($reason)
        );
    }
    else {
        netbar_away_status_print(
            '[AWAY] Failed to set AWAY on ' . $network . '.'
        );
    }
}

sub netbar_auto_away_set_idle_networks {
    return unless Irssi::settings_get_bool(
        'network_statusbars_auto_away_enabled'
    );

    my @set;
    for my $server (netbar_away_connected_servers()) {
        # An existing AWAY without our ownership is manual (also after a script
        # reload), therefore it must never be overwritten by automatic AWAY.
        next if netbar_away_server_is_active($server);

        my $key = netbar_away_session_key($server);
        next if @{matrix_away_queue($server)};
        next if length($key) && exists $auto_away_servers{$key};

        if (netbar_away_send_set($server, matrix_away_text('reason'), 1)) {
            push @set, netbar_away_server_label($server);
        }
    }

    if (@set) {
        my $minutes = int(netbar_away_setting_seconds(
            'network_statusbars_auto_away_idle', 3600,
        ) / 60);
        $minutes = 60 if $minutes < 1;
        netbar_away_status_print(
            '[AUTO-AWAY] After ' . $minutes
            . ' min of inactivity, requested AWAY on: '
            . join(', ', @set)
            . '. Existing manual AWAY settings were preserved.'
        );
    }
}

sub netbar_auto_away_clear_owned {
    my ($cause) = @_;
    my @cleared;

    for my $server (netbar_away_connected_servers()) {
        my $key = netbar_away_session_key($server);
        for my $req (@{matrix_away_queue($server)}) {
            $req->{cancel} = 1 if $req->{automatic};
        }
        next unless length($key) && exists $auto_away_servers{$key};

        if (netbar_away_send_clear($server)) {
            push @cleared, netbar_away_server_label($server);
        }
    }

    if (@cleared) {
        my $prefix = defined($cause) && $cause eq 'disabled'
            ? '[AUTO-AWAY] Disabled; requested removal of automatic AWAY on: '
            : '[AUTO-AWAY] Channel activity requested removal of automatic AWAY on: ';
        netbar_away_status_print(
            $prefix . join(', ', @cleared)
            . '. Manual AWAY settings were preserved.'
        );
    }
    return scalar @cleared;
}

# Record one confirmed piece of channel activity in one place. Calling this
# more than once for the same outgoing line is harmless: the first call clears
# the owned markers and later fallbacks simply refresh the idle timestamp.
sub netbar_auto_away_note_channel_activity {
    $last_channel_activity_at = time();
    netbar_auto_away_clear_owned();
}

sub netbar_auto_away_is_joined_channel_item {
    my ($item) = @_;
    return 0 unless $item && $item->{server};

    my $type = uc($item->{type} // '');
    return 0 unless $type eq 'CHANNEL' || ref($item) =~ /Channel/i;
    return $item->{joined} ? 1 : 0;
}

sub netbar_auto_away_channel_activity {
    my ($server, $message, $target) = @_;
    return unless $server && defined($target) && length($target);

    my $channel = netbar_find_message_channel($server, $target);
    return unless $channel && $channel->{joined};

    netbar_auto_away_note_channel_activity();
}

# "send text" is emitted directly from the input path and is therefore more
# dependable than waiting only for message own_public. It also fires early
# enough to send AWAY clear before the user's new channel line. Commands other
# than /me and /action do not count as channel activity; //escaped text does.
sub netbar_auto_away_send_text_activity {
    my ($line, $server, $window_item) = @_;
    return unless defined($line) && length($line);
    return unless netbar_auto_away_is_joined_channel_item($window_item);

    my $trimmed = $line;
    $trimmed =~ s/^\s+//;
    return unless length $trimmed;
    return if $trimmed =~ m{^/(?!/)}
        && $trimmed !~ m{^/(?:me|action)(?:\s|$)}i;

    netbar_auto_away_note_channel_activity();
}

# Some Irssi builds route actions straight through command signals without a
# useful send-text callback. Observe both spellings without stopping or
# replacing the native command.
sub netbar_auto_away_command_action_activity {
    my ($data, $server, $window_item) = @_;
    return unless defined($data) && $data =~ /\S/;
    return unless netbar_auto_away_is_joined_channel_item($window_item);

    netbar_auto_away_note_channel_activity();
}

sub netbar_auto_away_timer_tick {
    return unless Irssi::settings_get_bool(
        'network_statusbars_auto_away_enabled'
    );

    my $idle_seconds = netbar_away_setting_seconds(
        'network_statusbars_auto_away_idle',
        3600,
    );
    $idle_seconds = 3600 if $idle_seconds < 60;

    return if time() - $last_channel_activity_at < $idle_seconds;
    netbar_auto_away_set_idle_networks();
}

sub matrix_apply_away_timer {
    my $was = defined $auto_away_timer_tag;
    netbar_auto_away_restart_timer();
    netbar_auto_away_clear_owned('disabled') if $was && !defined $auto_away_timer_tag;
}

sub netbar_auto_away_restart_timer {
    my $enabled = Irssi::settings_get_bool('network_statusbars_auto_away_enabled');
    my $idle = Irssi::settings_get_time('network_statusbars_auto_away_idle');
    if ($enabled && $auto_away_timer_tag && defined($auto_away_interval_seen)
        && $auto_away_interval_seen == $idle) {
        return;
    }
    $auto_away_interval_seen = $idle;
    if ($auto_away_timer_tag) {
        Irssi::timeout_remove($auto_away_timer_tag);
        $auto_away_timer_tag = undef;
    }

    return unless $enabled;
    $last_channel_activity_at = time();
    $auto_away_timer_tag = Irssi::timeout_add(
        30_000,
        'netbar_auto_away_timer_tick',
        0,
    );
}

sub netbar_auto_away_parse_duration_minutes {
    my ($value) = @_;
    $value = lc($value // '');
    $value =~ s/^\s+|\s+$//g;

    my $minutes;
    if ($value =~ /\A(\d+)\s*(?:m|min|mins|minute|minutes)?\z/) {
        $minutes = int($1);
    }
    elsif ($value =~ /\A(\d+)\s*(?:h|hr|hrs|hour|hours)\z/) {
        $minutes = int($1) * 60;
    }
    return undef unless defined($minutes)
        && $minutes >= 1 && $minutes <= 10_080;
    return $minutes;
}

sub netbar_command_autoaway {
    my ($data) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;
    my $command = lc($data);
    $command = 'status' unless length $command;

    if ($data =~ /\A(reason|notice)(?:\s+(.+))?\z/i) {
        my ($type,$value)=(lc($1),$2);
        my $kind=$type eq 'reason' ? 'reason' : 'reply';
        if (defined $value) {
            $value='' if lc($value) eq 'default';
            return netbar_away_status_print('[AUTO-AWAY] Use one line, up to 220 UTF-8 bytes.')
                unless matrix_away_write($kind,$value);
        }
        netbar_away_status_print('[AUTO-AWAY] '.ucfirst($type).' | '.netbar_away_status_text(matrix_away_text($kind)));
        return;
    }
    if ($command eq 'on') {
        matrix_setting_bool('network_statusbars_auto_away_enabled', 1);
        # Enabling starts a fresh configured interval instead of immediately
        # consuming inactivity accumulated while the feature was disabled.
        $last_channel_activity_at = time();
        netbar_auto_away_restart_timer();
        my $minutes = int(netbar_away_setting_seconds(
            'network_statusbars_auto_away_idle', 3600,
        ) / 60);
        $minutes = 60 if $minutes < 1;
        netbar_away_status_print(
            '[AUTO-AWAY] ON - global AWAY starts after ' . $minutes
            . ' min without '
            . 'a channel message or /me from you.'
        );
        return;
    }

    if ($command eq 'off') {
        matrix_setting_bool('network_statusbars_auto_away_enabled', 0);
        netbar_auto_away_restart_timer();
        my $cleared = netbar_auto_away_clear_owned('disabled');
        netbar_away_status_print(
            '[AUTO-AWAY] OFF - global AWAY will not be set automatically. '
            . 'Manual AWAY settings are preserved.'
        ) unless $cleared;
        return;
    }

    if ($command =~ /\Aduration(?:\s+(.+))?\z/) {
        my $minutes = netbar_auto_away_parse_duration_minutes($1 // '');
        if (!defined $minutes) {
            netbar_away_status_print(
                'Usage: /autoaway duration 1-10080[min] (e.g. 60min, 120min or 2h)'
            );
            return;
        }

        # Irssi parses bare values as seconds but reads back milliseconds.
        my $name = 'network_statusbars_auto_away_idle';
        unless (Irssi::settings_set_time($name, $minutes . 'min')
                && Irssi::settings_get_time($name) == $minutes * 60_000) {
            netbar_away_status_print('[AUTO-AWAY] Irssi did not accept the requested timeout. Check /autoaway status.');
            return;
        }
        matrix_auto_queue();
        # Changing the threshold starts a new full interval. This avoids an
        # immediate AWAY when the new duration is shorter than elapsed idle.
        $last_channel_activity_at = time();
        netbar_auto_away_restart_timer();
        my $enabled = Irssi::settings_get_bool(
            'network_statusbars_auto_away_enabled'
        ) ? 'ON' : 'OFF';
        netbar_away_status_print(
            '[AUTO-AWAY] Timeout set to ' . $minutes
            . ' min | status: ' . $enabled
            . ' | countdown starts now.'
        );
        return;
    }

    if ($command eq 'status') {
        my $enabled = Irssi::settings_get_bool(
            'network_statusbars_auto_away_enabled'
        ) ? 'ON' : 'OFF';
        my $minutes = int(netbar_away_setting_seconds(
            'network_statusbars_auto_away_idle', 3600,
        ) / 60);
        $minutes = 60 if $minutes < 1;
        my $notice = Irssi::settings_get_bool(
            'network_statusbars_away_notice_enabled'
        ) ? 'ON' : 'OFF';
        my $message = Irssi::settings_get_bool(
            'network_statusbars_away_store_message_text'
        ) ? 'ON' : 'OFF';
        netbar_away_status_print(
            '[AUTO-AWAY] ' . $enabled . ' | idle timeout: ' . $minutes
            . ' min | NOTICE: ' . $notice
            . ' | PM replies: ' . (Irssi::settings_get_bool('matrix_away_pm_notice') && $notice eq 'ON' ? 'ON':'OFF')
            . ' | full report text: ' . $message . '.'
        );
        return;
    }

    netbar_away_status_print(
        'Usage: /autoaway on|off|status|duration 1-10080[min]|reason TEXT|notice TEXT'
    );
}

sub netbar_command_channel_context {
    my ($data, $server, $witem) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;

    # Window numbers are global in Irssi. Resolve before looking at the
    # current server and reject a shared window rather than guessing a target.
    if ($data =~ /\A[0-9]+\z/) {
        return (undef, undef, 'Invalid window number.') unless $data =~ /\A[1-9][0-9]{0,8}\z/;
        my @matches = grep {
            my $win = $_ && $_->{joined} && $_->{server} ? eval { $_->window() } : undef;
            $win && $win->{refnum} == $data && !netbar_sidebar_is_window($win)
        } Irssi::channels();
        return (undef, undef, "No joined channel in window $data.") unless @matches;
        return (undef, undef, "Several channels in window $data. Use a channel name on its network.")
            if @matches > 1;
        return ($matches[0]{server}, $matches[0], '');
    }

    $server ||= $witem->{server} if $witem && $witem->{server};
    if (!$server) {
        my $window = Irssi::active_win();
        my $item = $window ? $window->{active} : undef;
        $server = $item->{server} if $item && $item->{server};
    }

    my $channel_name = $data;
    if (!length($channel_name) && $witem) {
        my $kind = netbar_item_kind($witem);
        $channel_name = $witem->{name} // '' if $kind eq 'CHANNEL';
    }

    return (undef, undef, 'No active network.') unless $server;
    return (undef, undef, 'Specify a joined channel or its window number.')
        unless length $channel_name;

    my $channel = eval { $server->channel_find($channel_name) };
    return (undef, undef, 'Joined channel not found: ' . $channel_name
        . ' on the current network.')
        unless $channel && $channel->{joined};

    return ($server, $channel, '');
}

sub netbar_command_collapse { netbar_set_collapsed(1, $_[0]); }
sub netbar_command_expand   { netbar_set_collapsed(0, $_[0]); }

sub netbar_set_collapsed {
    my ($collapse, $network) = @_;
    $network //= '';
    $network =~ s/^\s+|\s+$//g;
    $network = netbar_active_network_name() unless length $network;
    my $server = netbar_server_for_network($network);
    return netbar_navigation_notice('MATRIX: specify a connected network tag, e.g. IRCnet2.')
        unless $server;
    my $tag = lc(netbar_network_name_for_server($server));
    if ($collapse) { $collapsed_networks{$tag} = 1; }
    else           { delete $collapsed_networks{$tag}; }

    # Never focus a hidden query or acknowledge anything on a fold.
    undef $netbar_mouse_drag;
    undef $netbar_mouse_press_target;
    undef $netbar_sidebar_manual_start;
    $netbar_sidebar_reveal_key = $tag . "\0header";
    netbar_schedule_refresh();
}

sub netbar_command_pin   { netbar_set_pin(1, @_); }
sub netbar_command_unpin { netbar_set_pin(0, @_); }

sub netbar_set_pin {
    my ($pin, $data, $server, $witem) = @_;
    my ($srv, $channel, $error) = netbar_command_channel_context($data, $server, $witem);
    return netbar_navigation_notice('[PIN] ' . netbar_away_status_text($error)) if length $error;
    my $key = netbar_channel_key($srv, $channel->{name});
    return unless length $key;
    if ($pin) { $pinned_channels{$key} = 1; }
    else      { delete $pinned_channels{$key}; }
    matrix_setting_str('matrix_pinned_channels',
        join(',', map { matrix_key_token($_) } sort keys %pinned_channels));
    undef $netbar_mouse_drag;
    netbar_sidebar_follow_active();
}

sub netbar_command_mute {
    my ($data, $server, $witem) = @_;
    $data //= '';
    $data =~ s/^\s+|\s+$//g;
    my ($duration, $seconds);
    if ($data =~ s/(?:\A|\s+)([0-9]+)([smhd])\z//i) {
        my ($amount, $unit) = ($1, lc $2);
        return netbar_navigation_notice('MATRIX: use a positive duration such as 30m or 2h.')
            unless $amount =~ /\A[1-9][0-9]{0,6}\z/;
        my %factor = (s => 1, m => 60, h => 3600, d => 86400);
        $seconds = $amount * $factor{$unit};
        $duration = $amount . $unit;
    }
    return netbar_navigation_notice('MATRIX: /mute 24 30m or /mute #channel 2h. Units: s, m, h, d.')
        if $data =~ /\s/;
    my ($srv, $channel, $error) =
        netbar_command_channel_context($data, $server, $witem);
    if (length $error) {
        netbar_away_status_print('[MUTE] ' . netbar_away_status_text($error));
        return;
    }

    my $key = netbar_channel_key($srv, $channel->{name});
    return unless length $key;

    my $network = netbar_away_status_text(
        netbar_network_name_for_server($srv) || netbar_server_tag($srv) || '?'
    );
    my $name = exists $matrix_hidden_channels{$key} ? $matrix_hidden_label
        : netbar_away_status_text($channel->{name} // '?');

    if (netbar_channel_is_muted($srv, $channel->{name}, 1)) {
        netbar_away_status_print('[MUTE] ' . $network . '/' . $name
            . ': channel is already muted.');
        return;
    }

    if ($seconds) {
        $timed_mute_until{$key} = sprintf('%.3f', time() + $seconds);
    }
    else {
        delete $timed_mute_until{$key};
        $muted_channels{$key} = 1;
    }
    delete $message_activity{$key};
    delete $nick_attention{$key};
    delete $channel_unread_count{$key};
    matrix_mentions_clear($key);
    netbar_muted_channels_save();
    netbar_schedule_refresh();
    netbar_away_status_print('[MUTE] ' . $network . '/' . $name
        . ($seconds ? ": notifications muted for $duration." : ': notifications muted until /unmute.'));
}

sub netbar_command_unmute {
    my ($data, $server, $witem) = @_;
    my ($srv, $channel, $error) =
        netbar_command_channel_context($data, $server, $witem);
    if (length $error) {
        netbar_away_status_print('[MUTE] ' . netbar_away_status_text($error));
        return;
    }

    my $key = netbar_channel_key($srv, $channel->{name});
    return unless length $key;

    my $network = netbar_away_status_text(
        netbar_network_name_for_server($srv) || netbar_server_tag($srv) || '?'
    );
    my $name = exists $matrix_hidden_channels{$key} ? $matrix_hidden_label
        : netbar_away_status_text($channel->{name} // '?');

    if (!netbar_channel_is_muted($srv, $channel->{name}, 1)
            && ($timed_mute_until{$key} // 0) <= time()) {
        netbar_away_status_print('[MUTE] ' . $network . '/' . $name
            . ': channel is not muted.');
        return;
    }

    delete $muted_channels{$key};
    delete $timed_mute_until{$key};
    delete $message_activity{$key};
    delete $nick_attention{$key};
    delete $channel_unread_count{$key};
    matrix_mentions_clear($key);
    netbar_muted_channels_save();
    netbar_schedule_refresh();
    netbar_away_status_print('[MUTE] ' . $network . '/' . $name
        . ': notifications unmuted.');
}

sub netbar_signal_away_mode_changed {
    my ($server) = @_;
    return unless $server;

    my $key = netbar_away_session_key($server);
    if (netbar_away_server_is_active($server)) {
        netbar_away_session_for_server($server, 1);
    }
    elsif (length($key)) {
        delete $matrix_away_confirmed{$key};
        delete $auto_away_servers{$key};
        my $state = delete $away_mention_sessions{$key};
        netbar_away_report_session($state, $server) if $state;
    }

    netbar_schedule_refresh();
}

sub netbar_signal_channel_action { netbar_signal_channel_message(@_, 1); }

sub netbar_signal_channel_message {
    my ($server, $message, $nick, $address, $target, $is_action) = @_;
    # Servers supporting echo-message may reflect our own outgoing text.
    return if $server && defined($nick) && length($nick)
        && matrix_irc_casefold($server, $nick) eq matrix_irc_casefold($server, $server->{nick});
    my $channel = netbar_find_message_channel($server, $target);
    return unless $channel && $channel->{joined};
    my $level = Irssi::MSGLEVEL_PUBLIC();
    $level |= Irssi::MSGLEVEL_ACTIONS() if $is_action;
    return if $server->ignore_check($nick, $address // '', $channel->{name}, $message, $level);

    my $key = netbar_channel_key($server, $channel->{name});
    return unless length $key;

    # A muted channel remains visible and continues receiving normal lines, but
    # it creates no sidebar activity, nick alert, AWAY NOTICE or AWAY report.
    if (netbar_channel_is_muted($server, $channel->{name})) {
        delete $message_activity{$key};
        delete $nick_attention{$key};
        delete $channel_unread_count{$key};
        matrix_mentions_clear($key);
        netbar_schedule_refresh();
        return;
    }

    nicklist_note_speaker($channel, $nick);
    my $mentions_own_nick = netbar_message_mentions_own_nick($server, $message);
    if ($mentions_own_nick) {
        netbar_away_record_mention(
            $server,
            $message,
            $nick,
            $channel->{name},
        );
    }

    if (netbar_channel_is_current($channel)) {
        # Normal text in a live window changes no sidebar row if there
        # is no activity to clear. Leave any already queued refresh alone.
        # Speaker, logging and mention handling have separate paths.
        return if !$mentions_own_nick && !$matrix_privacy && !$matrix_inbox
            && !$matrix_nick_menu && (!$matrix_menu || $matrix_menu->{id} eq 'home')
            && !exists($message_activity{$key}) && !exists($nick_attention{$key})
            && !exists($channel_unread_count{$key}) && !exists($matrix_mentions{$key});
        delete $message_activity{$key};
        delete $nick_attention{$key};
        delete $channel_unread_count{$key};
        matrix_mentions_clear($key);
        # A masked active channel has no unread count to repaint. The
        # transition always queues a sidebar refresh when it releases.
        return if $netbar_matrix_running;
    }
    else {
        $channel_unread_count{$key} = ($channel_unread_count{$key} // 0) + 1;
        if ($mentions_own_nick) {
            # Keep mention priority even if ordinary traffic follows it.
            $nick_attention{$key} = 1;
            delete $message_activity{$key};
        }
        else {
            $message_activity{$key} ||= time();
        }
    }

    netbar_schedule_refresh();
}

sub netbar_item_kind {
    my ($item) = @_;
    return '' unless $item;

    my $type = uc($item->{type} // '');
    return 'CHANNEL' if $type eq 'CHANNEL' || ref($item) =~ /Channel/i;
    return 'QUERY'   if $type eq 'QUERY'   || ref($item) =~ /Query/i;
    return '';
}

sub netbar_remember_active_item {
    my $window = Irssi::active_win();
    return 0 unless $window;

    my $item = $window->{active};
    my $kind = netbar_item_kind($item);
    return 0 unless length $kind;
    return 0 unless $item->{server} && defined($item->{name})
        && length($item->{name});

    return 0 unless matrix_connection_is_current($item->{server});
    my $network = netbar_network_name_for_server($item->{server});
    return 0 unless length $network;

    my $tag = netbar_server_tag($item->{server});
    $last_item_by_network{lc $network} = {
        network => $network,
        tag     => $tag,
        name    => $item->{name},
        kind    => $kind,
        seen    => time(),
    };

    $last_channel_by_network{lc $network} = $item->{name}
        if $kind eq 'CHANNEL';
    return 1;
}

sub netbar_resolve_remembered_item {
    my ($network) = @_;
    return undef unless defined($network) && length($network);

    my $entry = $last_item_by_network{lc $network};
    return undef unless $entry;

    my $server = length($entry->{tag} // '')
        ? Irssi::server_find_tag($entry->{tag})
        : undef;
    if (!$server || !$server->{connected}) {
        delete $last_item_by_network{lc $network};
        return undef;
    }

    my $actual_network = netbar_network_name_for_server($server);
    if (!length($actual_network) || lc($actual_network) ne lc($network)) {
        delete $last_item_by_network{lc $network};
        return undef;
    }

    my $item;
    if (($entry->{kind} // '') eq 'QUERY') {
        $item = eval { $server->query_find($entry->{name}) };
    }
    else {
        $item = eval { $server->channel_find($entry->{name}) };
        $item = undef if $item && !$item->{joined};
    }

    if (!$item) {
        delete $last_item_by_network{lc $network};
        return undef;
    }

    # Keep the remembered spelling current after case-only nick/channel changes.
    $entry->{name} = $item->{name}
        if defined($item->{name}) && length($item->{name});
    return $item;
}

sub netbar_first_query_for_network {
    my ($network) = @_;
    my @queries;

    for my $query (Irssi::queries()) {
        next unless $query && $query->{server} && defined($query->{name});
        my $query_network = netbar_network_name_for_server($query->{server});
        next unless length($query_network)
            && lc($query_network) eq lc($network);

        my $window = eval { $query->window() };
        next unless $window && defined($window->{refnum});
        push @queries, {
            item   => $query,
            key    => pmu_query_key_from_item($query),
            refnum => int($window->{refnum}),
            name   => $query->{name},
        };
    }

    @queries = sort {
        ($matrix_pm_recent{$b->{key}} // 0) <=> ($matrix_pm_recent{$a->{key}} // 0)
            || $a->{refnum} <=> $b->{refnum}
            || lc($a->{name}) cmp lc($b->{name})
    } @queries;

    return @queries ? $queries[0]->{item} : undef;
}

sub netbar_fallback_item_for_network {
    my ($network) = @_;

    my @channels = netbar_channel_entries_for_network($network);
    if (@channels) {
        my $selected = netbar_selected_entry_for_network($network, \@channels);
        return $selected->{channel} if $selected && $selected->{channel};
    }

    return netbar_first_query_for_network($network);
}

sub netbar_server_for_network {
    my ($network) = @_;
    return undef unless defined($network) && length($network);

    for my $server (Irssi::servers()) {
        next unless $server && $server->{connected};
        my $candidate = netbar_network_name_for_server($server);
        return $server if length($candidate)
            && lc($candidate) eq lc($network);
    }
    return undef;
}
sub netbar_focus_identity {
    my ($item) = @_;
    return '' unless $item && $item->{_irssi} && $item->{server};
    my $win = eval { $item->window() };
    my $conn = matrix_connection_identity($item->{server});
    return '' unless $win && $win->{_irssi} && length $conn;
    return join(':', $conn, $win->{_irssi}, $item->{_irssi});
}

sub netbar_focus_matches {
    my ($expected) = @_;
    my $active = Irssi::active_win();
    return 0 unless $active && $active->{active} && length $expected;
    my $win = eval { $active->{active}->window() };
    return $win && ($win->{_irssi} // '') eq ($active->{_irssi} // '')
        && netbar_focus_identity($active->{active}) eq $expected;
}

sub netbar_focus_item {
    my ($item) = @_;
    my $active = Irssi::active_win();
    if ($active && netbar_sidebar_is_window($active)) {
        my $content = netbar_sidebar_content_window();
        Irssi::command('^window goto ' . int($content->{refnum}))
            if $content && defined($content->{refnum});
    }
    return 0 unless $item && $item->{server}
        && defined($item->{name}) && length($item->{name});

    my $window = eval { $item->window() };
    return 0 unless $window && defined($window->{refnum});
    my $expected = netbar_focus_identity($item);
    return 0 unless length $expected;
    netbar_sidebar_disable_autostick();

    my $tag  = netbar_server_tag($item->{server});
    my $name = $item->{name};
    my $kind = netbar_item_kind($item);

    Irssi::command('^window goto ' . int($window->{refnum}));

    # Reacquire and activate the exact Windowitem. Name-only /WINDOW ITEM GOTO
    # is ambiguous when two networks have an item with the same name.
    my $fresh_server = length($tag) ? Irssi::server_find_tag($tag) : undef;
    my $fresh_item;
    if ($fresh_server && $kind eq 'QUERY') {
        $fresh_item = eval { $fresh_server->query_find($name) };
    }
    elsif ($fresh_server && $kind eq 'CHANNEL') {
        $fresh_item = eval { $fresh_server->channel_find($name) };
    }
    return 0 unless $fresh_item;

    my $active_window = Irssi::active_win();
    my $active_item = $active_window ? $active_window->{active} : undef;
    my $same_item = $active_item
        && $active_item->{server} && $fresh_item && $fresh_item->{server}
        && netbar_server_tag($active_item->{server})
            eq netbar_server_tag($fresh_item->{server})
        && defined($active_item->{name}) && defined($fresh_item->{name})
        && matrix_irc_casefold($active_item->{server}, $active_item->{name}) eq matrix_irc_casefold($fresh_item->{server}, $fresh_item->{name});

    if (!$same_item && $fresh_item) {
        my $activated = eval { $fresh_item->set_active(); 1 };
        # Compatibility fallback for unusually old Irssi builds.
        Irssi::command('^window item goto ' . $name) unless $activated;
    }
    return 0 unless netbar_focus_matches($expected);
    # A focus change acknowledges the exact query only when its view is at
    # the bottom. Clicking a scrolled query preserves its unread time/colour.
    if ($kind eq 'QUERY' && defined &pmu_clear_query_item
            && !matrix_window_scrolled($window)) {
        pmu_clear_query_item($fresh_item);
        pmu_remember_query_item($fresh_item)
            if defined &pmu_remember_query_item;
    }

    netbar_remember_active_item();
    netbar_clear_current_channel_activity();
    netbar_schedule_refresh();
    return 1;
}

sub netbar_focus_network_status {
    my ($network) = @_;
    my $server = netbar_server_for_network($network);
    return 0 unless $server;

    netbar_sidebar_disable_autostick();

    my $tag = netbar_server_tag($server);
    return 0 unless length $tag;
    {
        local $netbar_selecting_status = 1;
        Irssi::command('^window goto 1');
        return 0 unless netbar_status_window_is_active();
        Irssi::command('^window server ' . $tag);
    }
    return 0 unless netbar_status_network_is_active($network);
    netbar_clear_status_attention($tag);

    netbar_schedule_refresh();
    return 1;
}


# -------------------------------------------------------------------------
# Matrix channel transition
# -------------------------------------------------------------------------

sub netbar_matrix_in_screen {
    return (length($ENV{STY} // '') || ($ENV{TERM} // '') =~ /^screen(?:[.-]|$)/)
        ? 1 : 0;
}

sub netbar_matrix_raw_effects_allowed {
    # Screen keeps its own opt-ins for transitions and typing.
    # Startup is allowed only on a direct terminal.
    return !netbar_matrix_in_screen();
}

# TextUI's outer thaw can issue cnorm (show cursor) *after* our hook.
# Hold exactly one extra refresh while locked. Native drawing continues,
# but its line-buffered C stdout must reach the tty before raw overlays.
# Flushing Perl's STDOUT does not flush that separate stdio stream.
#
# On glibc an input underflow on a line-buffered terminal first flushes
# line-buffered stdout. Use a private, locked PTY master with no peer and
# O_NONBLOCK. Never read the user's tty. No child process or polling.
# If unavailable, keep the regular per-frame thaw and cursor masking.
my $matrix_privacy_sink;

sub matrix_privacy_drain {
    my ($sink) = @_;
    local $!;
    my $n = read($sink, my $ignore, 1);
    my $ok = !defined($n) && ($!{EAGAIN} || $!{EWOULDBLOCK});
    $sink->clearerr;
    return $ok;
}

sub matrix_privacy_hold {
    return if $matrix_privacy_sink || $matrix_unloading || $^O ne 'linux';
    local ($@, $!);
    my $sink = eval {
        require Config;
        return unless ($Config::Config{gnulibc_version} // '') =~ /\A2\./
            && $Config::Config{useperlio} && POSIX::isatty(1) && -t STDERR;
        return if defined($ENV{_STDBUF_O}) && $ENV{_STDBUF_O} !~ /\A(?:L|0)\z/;
        open my $h, '<:stdio', '/dev/ptmx' or return;
        return unless -c $h && (stat $h)[6] == 0x502 && -t $h;
        my $flags = fcntl($h, Fcntl::F_GETFL(), 0);
        return unless defined $flags && fcntl($h, Fcntl::F_SETFL(), $flags | O_NONBLOCK);
        $flags = fcntl($h, Fcntl::F_GETFL(), 0);
        return unless defined $flags && ($flags & O_NONBLOCK);
        return unless matrix_privacy_drain($h);
        $h;
    } or return;
    Irssi::term_refresh_freeze();
    $matrix_privacy_sink = $sink;
}

sub matrix_privacy_release {
    return unless $matrix_privacy_sink;
    undef $matrix_privacy_sink;
    Irssi::term_refresh_thaw();
}

sub netbar_matrix_write {
    my ($data) = @_;
    return 0 unless defined($data) && length($data);

    # Irssi TextUI wraps a main-loop dispatch (including timers and
    # script unload) in one native freeze. Even a redraw with no print
    # signal may leave part of a CSI in that frame. Commit this boundary
    # once, immediately restoring the dispatch depth before our write.
    # Never unwind a MATRIX batch or loop over somebody else's holds.
    return 0 if $matrix_refresh_freeze_depth;
    if ($matrix_privacy_sink) {
        local $@;
        matrix_privacy_release() unless eval { matrix_privacy_drain($matrix_privacy_sink) };
    }
    unless ($matrix_privacy_sink) {
        Irssi::term_refresh_thaw();
        Irssi::term_refresh_freeze();
    }
    # Keep Screen's virtual cursor hidden, including when a native frame
    # restores it after keystrokes or sidebar changes.
    $data .= "\e[?25l" if $matrix_privacy && !$matrix_unloading && substr($data,-6) ne "\e[?25l";
    my $offset = 0;
    my $length = length($data);
    while ($offset < $length) {
        my $written = syswrite(STDERR, $data, $length - $offset, $offset);
        next if !defined($written) && $!{EINTR};
        return 0 unless defined($written) && $written > 0;
        $offset += $written;
    }
    return 1;
}

# Use only the known chat rectangle. The two rows above it and five below
# belong to Irssi. An unrecognised layout is safer left entirely to Irssi.
sub netbar_matrix_geometry {
    my ($win) = @_;
    return unless $win && $netbar_sidebar_chrome_ready && -t STDERR;
    my $side = netbar_sidebar_window();
    return unless $side && !netbar_sidebar_is_window($win);
    my $size = '';
    return unless ioctl(STDERR, 0x5413, $size);
    my ($rows, $cols) = unpack('S4', $size);
    my $left = int($side->{width} // 0) + 1;
    my $w = int($win->{width} // 0);
    my $h = int($win->{height} // 0);
    return unless $left > 1 && $left + $w == $cols
        && int($side->{height} // 0) == $rows && $h + 7 == $rows
        && $w >= 20 && $h >= 8
        && $w <= $MATRIX_MAX_MATRIX_COLUMNS && $h <= $MATRIX_MAX_MATRIX_ROWS;
    return ($left, $w, $h);
}

# Keep the terminal cursor, rendition and input position intact. Each
# colour group contains just the positions which changed since the last tick.
sub netbar_matrix_paint {
    my ($effect, $elapsed) = @_;
    my @runs = ('', '', '', '', '');
    my %next;
    if (defined $elapsed) {
        # Irssi can write at the bottom-left of its masked view after a
        # Screen repaint. Reassert that single cell, even if the lane
        # was empty or unchanged. The live chat overlay never uses this.
        if ($effect->{origin}) {
            my $at = $effect->{origin};
            delete $effect->{cells}{$at};
            $runs[0] = $at . ' ';
        }
        for my $lane (@{$effect->{lanes}}) {
            my ($x, $phase, $speed, $len, $letters) = @$lane;
            my $head = int($phase + $elapsed * $speed) % ($effect->{height} + $len);
            for my $d (0 .. $len - 1) {
                my $y = $head - $d;
                last if $y < 0;
                next if $y >= $effect->{height};
                my $at = "\e[" . ($y + 3) . ';' . $x . 'H';
                my $colour = $d == 0 ? 4 : $d <= 2 ? 3 : $d < $len - 2 ? 2 : 1;
                $next{$at} = $colour;
                next if ($effect->{cells}{$at} // 0) == $colour;
                # Stable glyph per cell, including when a slow link skips a frame.
                $runs[$colour] .= $at . substr($letters, $y % 64, 1);
            }
        }
    }
    for my $at (keys %{$effect->{cells}}) {
        $runs[0] .= $at . ' ' unless exists $next{$at};
    }
    $effect->{cells} = \%next;
    return matrix_write_runs('style', @runs);
}

# Window transitions follow the theme. Each overlay has its own tint.
sub matrix_write_runs {
    my ($tint, @runs) = @_;
    my $style = $matrix_effect_tints{$tint} // $matrix_styles{$matrix_style};
    my $base = $style->[2];
    my @sgr = ('0', "0;2;$base", "0;$base", "0;$style->[1]", '0;97');
    if ($matrix_has_palette) {
        @sgr[1..3] = map { "0;38;5;$_" } @{$style->[3]};
    }
    elsif ($tint eq 'neon' || ($tint eq 'style' && $matrix_style eq 'neon')) {
        @sgr[1..3] = ('0;32', '0;92', '0;1;92');
    }
    my $out = '';
    for my $i (0 .. $#runs) {
        $out .= "\e[" . $sgr[$i] . ';40m' . $runs[$i] if length $runs[$i];
    }
    return 1 unless length $out;
    return netbar_matrix_write("\e7" . $out . "\e[0m\e8");
}

# A prior /clear leaves empty rows even though history is available.
# Recover the visible range from the former top line, not all older text.
# A native bookmark expires if scrollback pruning removes its line.
sub netbar_matrix_restore_top {
    my ($view,$effect) = @_;
    return unless defined $effect->{subline};
    my $line = $view->get_bookmark('matrix_transition_top') or return;
    my ($rows,$guard) = (-$effect->{subline},0);
    while ($line && $rows < $view->{height}) {
        return if ++$guard > 2048;
        unless (($line->{info}{level}//0) & $view->{hidden_level}) {
            my $cache = $view->get_line_cache($line) or return;
            $rows += $cache->{count};
        }
        $line = $line->next();
    }
    return if $rows >= $view->{ypos}+1 || $rows < 0;
    $view->clear();
    $view->scroll(-$rows) if $rows;
}

sub netbar_matrix_finish {
    matrix_cancel_paint('transition') if $matrix_paint_waiting{transition};
    if (defined $netbar_matrix_timer_tag) {
        Irssi::timeout_remove($netbar_matrix_timer_tag);
        undef $netbar_matrix_timer_tag;
    }
    my $effect = $netbar_matrix_effect or return;
    undef $netbar_matrix_effect;
    $netbar_matrix_running = 0;
    Irssi::signal_remove('server event', \&netbar_matrix_traffic) if $effect->{traffic};
    $netbar_matrix_target_name = '';

    # Look up the original view again, even if the user moved elsewhere.
    # No native window, item, line or view survives in a timer closure.
    my ($win) = grep { matrix_visual_window_key($_) eq $effect->{window} } Irssi::windows();
    my $view = $win ? eval { $win->view() } : undef;
    if ($view && ($view->{_irssi} // '') eq $effect->{view}) {
        if ($view->{hidden_level} == -1) {
            # Re-anchor the masked viewport at its live edge before
            # revealing it. Only the view is cleared, never its buffer.
            # This avoids formatting thousands of off-screen lines.
            eval { $view->clear() } if $effect->{deep};
            $view->set_hidden_level($effect->{level});
            eval { netbar_matrix_restore_top($win->view(),$effect) } if defined $effect->{subline};
        }
        if (matrix_visual_window_key(Irssi::active_win()) eq $effect->{window}) {
            # Restore text with one native paint, never a delayed raw
            # eraser over the new channel or a resized nicklist.
            $view->redraw();
            nicklist_screen_after_redraw();
        }
    }
    return if $matrix_unloading;
    matrix_nick_colours_focus();
    netbar_schedule_refresh();
    netbar_matrix_input_cursor_schedule_apply(60);
}

sub netbar_matrix_cancel {
    if (defined $netbar_matrix_startup_timer_tag) {
        Irssi::timeout_remove($netbar_matrix_startup_timer_tag);
        undef $netbar_matrix_startup_timer_tag;
    }
    undef $netbar_matrix_pending_join;
    netbar_matrix_finish();
}

# A single socket dispatch can process many IRC events without running
# timers. Service one due frame at an event boundary. Never replay a
# backlog, consume the event, or hold on to the event's native objects.
sub netbar_matrix_traffic {
    my $effect = $netbar_matrix_effect or return;
    return if !defined($netbar_matrix_timer_tag) || $matrix_refresh_freeze_depth
        || $matrix_privacy || $matrix_unloading;
    return if Time::HiRes::clock_gettime(Time::HiRes::CLOCK_MONOTONIC()) < $effect->{due};
    netbar_matrix_resume_frame();
}

sub netbar_matrix_resume_frame {
    return unless $netbar_matrix_effect && defined $netbar_matrix_timer_tag;
    Irssi::timeout_remove($netbar_matrix_timer_tag);
    netbar_matrix_frame_tick();
}

sub netbar_matrix_frame_tick {
    undef $netbar_matrix_timer_tag;
    my $effect = $netbar_matrix_effect or return;
    my $ok = eval {
        # Either the timer or the event handler may have won the race
        # with the first writable-tty notification. Do not draw twice.
        matrix_cancel_paint('transition') if $matrix_paint_waiting{transition};
        my $now = Time::HiRes::clock_gettime(Time::HiRes::CLOCK_MONOTONIC());
        my $ms = int(1000 * ($now - $effect->{start}));
        my $left = $effect->{duration} - $ms;
        my $win = Irssi::active_win();
        my $view = $win ? $win->view() : undef;
        if ($left > 0 && $view && ($view->{_irssi} // '') eq $effect->{view}
            && (($win->{active} || {})->{_irssi} // '') eq $effect->{item}
            && !$matrix_privacy
            && $view->{hidden_level} == -1
            && join(',', netbar_matrix_geometry($win)) eq $effect->{geometry}
            && !$matrix_unloading
            && ($matrix_refresh_freeze_depth ? matrix_defer_paint('transition',1)
                : netbar_matrix_paint($effect, $ms / 1000))) {
            # The chat is masked. The common writer flushes the native
            # frame before output, even during a continuous text burst.
            # Native clearing at the start of a transition can reach into
            # the SCREEN nicklist. Queue one repair after the first frame.
            unless ($effect->{list_scheduled}) {
                $effect->{list_scheduled} = 1;
                nicklist_screen_after_redraw();
            }
            my $delay = $left < 32 ? $left : 32;
            $effect->{due} = $now + $delay / 1000;
            $netbar_matrix_timer_tag = Irssi::timeout_add_once(
                $delay < 10 ? 10 : $delay, 'netbar_matrix_frame_tick', 0);
        }
        1;
    };
    netbar_matrix_finish() unless $ok && defined $netbar_matrix_timer_tag;
}

sub netbar_matrix_begin {
    return 0 unless matrix_motion_allowed();
    my ($target_name) = @_;
    return 0 if $netbar_matrix_running || $matrix_unloading;
    return 0 unless netbar_matrix_raw_effects_allowed()
        || (length($target_name) && Irssi::settings_get_bool('matrix_screen_transition_enabled'));
    my $win = Irssi::active_win();
    my ($left, $width, $height) = netbar_matrix_geometry($win);
    return 0 unless $height;
    my $view = eval { $win->view() };
    # Never reset the user's scroll position or move a first-unread jump.
    return 0 unless $view && $view->{bottom} && $view->{_irssi}
        && defined($view->{hidden_level}) && $view->{hidden_level} != -1
        && $view->can('set_hidden_level') && $view->can('redraw');
    netbar_matrix_input_cancel() if defined($netbar_matrix_input_timer_tag)
        || $netbar_matrix_input_overlay_active;

    my $duration = Irssi::settings_get_int('matrix_duration_ms');
    $duration = 360 if !defined($duration) || $duration < 180;
    $duration = 900 if $duration > 900;
    my @lanes;
    my @alphabet = split //, '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    # Reserve the last column to avoid terminal autowrap, cap output on 4K.
    my $gap = 3 + int($width / 115);
    for (my $col = 1; $col < $width; $col += $gap + int(rand(3))) {
        my $len = 6 + int(rand(5));
        push @lanes, [$left + $col, rand($height + $len), 17 + rand(14),
            $len, join('', map { $alphabet[int(rand(@alphabet))] } 1 .. 64)];
    }
    $netbar_matrix_effect = {
        window => matrix_visual_window_key($win), view => $view->{_irssi},
        item => ($win->{active} || {})->{_irssi} // '',
        level => $view->{hidden_level}, geometry => join(',', $left, $width, $height),
        deep => ($view->{buffer}{lines_count} // 0) > 400,
        height => $height, lanes => \@lanes, cells => {}, duration => $duration,
        origin => netbar_matrix_in_screen() ? "\e[" . ($height + 2) . ';' . ($left + 1) . 'H' : '',
        start => Time::HiRes::clock_gettime(Time::HiRes::CLOCK_MONOTONIC()),
    };
    $netbar_matrix_target_name = $target_name;
    $netbar_matrix_running = 1;
    my $ok = eval {
        if ($view->{ypos} + 1 < $view->{height} && $view->{startline}
                && ($view->{subline} || $view->{startline}->prev())) {
            $view->set_bookmark('matrix_transition_top', $view->{startline});
            $netbar_matrix_effect->{subline} = $view->{subline} // 0;
        }
        $view->set_hidden_level(-1);
        $view->redraw() if !length($target_name) || scalar(my @items = $win->items()) > 1;
        $netbar_matrix_effect->{due} = $netbar_matrix_effect->{start} + 0.016;
        Irssi::signal_add_first('server event', \&netbar_matrix_traffic);
        $netbar_matrix_effect->{traffic} = 1;
        $netbar_matrix_timer_tag = Irssi::timeout_add_once(16, 'netbar_matrix_frame_tick', 0);
        # Draw as soon as the native mask reaches the terminal. Keep the
        # timer as a fallback if the tty is busy.
        matrix_defer_paint('transition',1);
        1;
    };
    netbar_matrix_finish() unless $ok;
    return $ok ? 1 : 0;
}

sub matrix_list_masked {
    my ($win) = @_;
    return $netbar_matrix_effect && $win && !$matrix_privacy
        && matrix_visual_window_key($win) eq $netbar_matrix_effect->{window};
}
sub matrix_list_start_frame {
    return unless $netbar_matrix_effect && !$netbar_matrix_effect->{list_scheduled};
    return if $matrix_refresh_freeze_depth || $matrix_privacy || $matrix_unloading;
    netbar_matrix_resume_frame();
}
sub matrix_list_transition { return $netbar_matrix_running; }
sub netbar_matrix_transition_mode {
    my $mode = lc(Irssi::settings_get_str('matrix_transition_mode') // 'window');
    return $mode eq 'join' ? 'join' : 'window';
}

sub netbar_matrix_start_for_item {
    return 0 unless matrix_motion_allowed();
    my ($target) = @_;
    # WINDOW mode is the clickable-sidebar transition. JOIN mode is
    # handled separately from the command signal and must not animate ordinary
    # switching between already joined channels. Input/startup remain separate.
    return 0 unless Irssi::settings_get_bool('matrix_enabled');
    return 0 unless netbar_matrix_transition_mode() eq 'window';
    return 0 unless netbar_item_kind($target) eq 'CHANNEL';
    return 0 unless $target->{server} && defined($target->{name})
        && length($target->{name});

    my $target_tag = netbar_server_tag($target->{server});
    my $window = Irssi::active_win();
    my $current = $window ? $window->{active} : undef;
    my $current_kind = netbar_item_kind($current);

    if ($current_kind eq 'CHANNEL') {
        return 0 unless $current->{server} && defined($current->{name});
        my $current_tag = netbar_server_tag($current->{server});
        return 0 if lc($current_tag) eq lc($target_tag)
            && matrix_irc_casefold($current->{server}, $current->{name}) eq matrix_irc_casefold($target->{server}, $target->{name});

    }
    elsif (!netbar_status_window_is_active() && $current_kind ne 'QUERY') {
        return 0;
    }
    # A first-unread bookmark may redraw synchronously. Give it priority.
    my $name = $target->{name};
    my $mention = $matrix_mentions{netbar_channel_key($target->{server}, $name)};
    my $jump = $mention && $mention->{count};
    netbar_matrix_begin($name) if netbar_focus_item($target) && !$jump;
    return 1;
}


# -------------------------------------------------------------------------
# Matrix input effect -- typed character briefly appears as random Matrix glyphs
# -----------------------------------------------------------------------------

sub netbar_matrix_input_random_glyph {
    # Keep the pool strictly one terminal cell wide. Full-width Katakana would
    # make the native Irssi cursor position drift on many terminals.
    my $pool = '01ZXCVBNMASDFGHJKLQWERTYUIOP23456789#$%&*+<>[]{}';
    return substr($pool, int(rand(length($pool))), 1);
}

sub netbar_matrix_cursor_style {
    my $style = lc(Irssi::settings_get_str('matrix_cursor_style') // 'underscore');
    return $style eq 'block' ? 'block' : 'underscore';
}

sub netbar_matrix_cursor_shape_sequence {
    return netbar_matrix_cursor_style() eq 'underscore'
        ? "\e[4 q"   # DECSCUSR: steady underline
        : "\e[2 q";  # DECSCUSR: steady block
}

# Visibility belongs to Privacy. Restore the selected shape and colour once
# on unlock. Outside Privacy there is no periodic cursor output.
my $matrix_cursor_masked = 0;
sub netbar_matrix_input_cursor_write_state {
    my ($include_colour,$ready) = @_;
    return unless -t STDERR;
    return if $netbar_matrix_running;
    return if defined($netbar_matrix_screen_attached) && !$netbar_matrix_screen_attached;

    my $state = ($include_colour ? "\e]12;#00ff00\a" : '')
        . "\e[?12l" . netbar_matrix_cursor_shape_sequence();
    my $locked = $matrix_privacy && !$matrix_unloading;
    $state = "\e]12;#000000\a\e[?25l" if $locked;
    return if !$locked && !$matrix_cursor_masked && $state eq $netbar_matrix_cursor_last_state;
    return if !$ready && matrix_defer_paint('cursor',1);
    # Screen 4.x does not reliably forward the extended cursor controls.
    # DCS passes these non-positioning controls to the attached terminal.
    my $wire = netbar_matrix_in_screen() ? "\eP" . $state . "\e\\" : $state;
    # Set visibility in both layers. The outer terminal may have been
    # replaced by reattach, even when the virtual screen hasn't resized.
    if ($locked && $matrix_cursor_masked && $state eq $netbar_matrix_cursor_last_state) {
        # Only the visibility needs reasserting between native repaints.
        $wire = netbar_matrix_in_screen() ? "\eP\e[?25l\e\\" : "\e[?25l";
    }
    $wire .= "\e[?25h" if !$locked && $matrix_cursor_masked;
    if (netbar_matrix_write($wire)) {
        $netbar_matrix_cursor_last_state = $state;
        $matrix_cursor_masked = $locked;
    }
}

sub netbar_matrix_input_cursor_commit {
    return unless $netbar_matrix_cursor_controller_active;
    return netbar_matrix_input_cursor_schedule_apply(100) if $netbar_matrix_running;
    netbar_matrix_input_cursor_write_state(1,1);
}

sub netbar_matrix_input_cursor_apply_after_redraw {
    undef $netbar_matrix_cursor_apply_tag;
    return unless $netbar_matrix_cursor_controller_active;
    if ($netbar_matrix_running) {
        netbar_matrix_input_cursor_schedule_apply(250);
        return;
    }
    netbar_matrix_input_cursor_write_state(1);
}

sub netbar_matrix_input_cursor_schedule_apply {
    my ($delay) = @_;
    return unless $netbar_matrix_cursor_controller_active;
    $delay = int($delay // 350);
    $delay = 50 if $delay < 50;
    $delay = 2000 if $delay > 2000;

    Irssi::timeout_remove($netbar_matrix_cursor_apply_tag)
        if defined $netbar_matrix_cursor_apply_tag;
    $netbar_matrix_cursor_apply_tag = Irssi::timeout_add_once(
        $delay,
        'netbar_matrix_input_cursor_apply_after_redraw',
        0,
    );
}

sub netbar_matrix_input_cursor_apply {
    return unless -t STDERR;

    if (defined $netbar_matrix_cursor_apply_tag) {
        Irssi::timeout_remove($netbar_matrix_cursor_apply_tag);
        undef $netbar_matrix_cursor_apply_tag;
    }
    $netbar_matrix_cursor_controller_active = 1;
    if ($netbar_matrix_running) {
        netbar_matrix_input_cursor_schedule_apply(250);
        return;
    }
    netbar_matrix_input_cursor_write_state(1);
}

sub netbar_matrix_input_cursor_restore {
    matrix_cancel_paint('cursor');
    $netbar_matrix_cursor_controller_active = 0;
    $netbar_matrix_cursor_last_state = '';

    if (defined $netbar_matrix_cursor_apply_tag) {
        Irssi::timeout_remove($netbar_matrix_cursor_apply_tag);
        undef $netbar_matrix_cursor_apply_tag;
    }
    return unless -t STDERR;

    # Restore the terminal's default cursor colour, shape and blink policy.
    my $reset = "\e]112\a\e[0 q";
    $reset = "\eP" . $reset . "\e\\" if netbar_matrix_in_screen();
    $reset .= "\e[?25h" if $matrix_cursor_masked;
    netbar_matrix_write($reset);
    $matrix_cursor_masked = 0;
}

# GNU Screen uses an owner execute bit to mark an attached display.
# A same-size reattach need not generate a resize event in Irssi. Inspect the
# session endpoint only as metadata: never read or write its control stream.
sub netbar_matrix_screen_socket_candidates {
    my $sty = $ENV{STY} // '';
    return () unless $sty =~ /\A[A-Za-z0-9_.:-]+\z/;

    my @pw = getpwuid($<);
    my $login = defined($pw[0]) ? $pw[0] : '';
    my $home_dir = defined($pw[7]) ? $pw[7] : '';
    return () unless $login =~ /\A[A-Za-z0-9_.-]+\z/;

    my @dirs;
    my $configured_dir = $ENV{SCREENDIR} // '';
    push @dirs, $configured_dir
        if length($configured_dir) && substr($configured_dir, 0, 1) eq '/';
    push @dirs,
        '/run/screen/S-' . $login,
        '/var/run/screen/S-' . $login,
        '/usr/tmp/screens/S-' . $login,
        '/tmp/screens/S-' . $login;
    push @dirs, $home_dir . '/.screen'
        if length($home_dir) && substr($home_dir, 0, 1) eq '/';

    my %seen;
    return map { $_ . '/' . $sty }
        grep { length($_) && !$seen{$_}++ } @dirs;
}

sub netbar_matrix_screen_endpoint_stat {
    my ($path) = @_;
    return () unless defined($path) && length($path);
    # Keep type, owner, mode and change time from the same non-following stat.
    my @st = Time::HiRes->can('lstat') ? Time::HiRes::lstat($path) : lstat($path);
    return () unless @st && $st[4] == $<;
    return () unless Fcntl::S_ISSOCK($st[2]) || Fcntl::S_ISFIFO($st[2]);
    return @st;
}

sub netbar_matrix_screen_attached_state {
    my @st = netbar_matrix_screen_endpoint_stat($netbar_matrix_screen_socket_path);
    unless (@st) {
        $netbar_matrix_screen_socket_path = '';
        for my $path (netbar_matrix_screen_socket_candidates()) {
            @st = netbar_matrix_screen_endpoint_stat($path);
            next unless @st;
            $netbar_matrix_screen_socket_path = $path;
            last;
        }
    }
    return undef unless @st;
    $netbar_matrix_screen_socket_change = join(':', $st[0], $st[1], sprintf('%.9f', $st[10]));
    return ($st[2] & 0100) ? 1 : 0;
}

sub netbar_matrix_screen_attach_recover {
    undef $netbar_matrix_screen_attach_recover_tag;
    my $attached = netbar_matrix_screen_attached_state();
    return unless defined($attached) && $attached;

    # Reattach is a lifecycle boundary, not a recurring repaint. Rebuild the
    # retained panel, recompute geometry and discard incomplete mouse packets.
    netbar_matrix_input_cancel();
    netbar_matrix_cancel();
    netbar_mouse_reset_gesture();
    $netbar_sidebar_last_signature = '';
    netbar_sidebar_forget_buffer();
    $netbar_matrix_cursor_last_state = '';
    Irssi::command('^resize');
    netbar_mouse_update_terminal_size();
    netbar_mouse_tracking_rearm();
    matrix_schedule_bottom_rows_redraw(1);
    netbar_schedule_refresh();
    Irssi::command('^redraw');
    netbar_matrix_input_cursor_schedule_apply(350);
}

sub netbar_matrix_screen_attach_tick {
    my $attached = netbar_matrix_screen_attached_state();
    return unless defined $attached;

    if (!defined $netbar_matrix_screen_attached) {
        $netbar_matrix_screen_attached = $attached;
        $netbar_matrix_screen_observed_change = $netbar_matrix_screen_socket_change;
        return;
    }

    my $changed = defined($netbar_matrix_screen_observed_change)
        && defined($netbar_matrix_screen_socket_change)
        && $netbar_matrix_screen_observed_change ne $netbar_matrix_screen_socket_change;
    if ($attached && (!$netbar_matrix_screen_attached || $changed)) {
        Irssi::timeout_remove($netbar_matrix_screen_attach_recover_tag)
            if defined $netbar_matrix_screen_attach_recover_tag;
        $netbar_matrix_screen_attach_recover_tag = Irssi::timeout_add_once(
            250,
            'netbar_matrix_screen_attach_recover',
            0,
        );
    }
    $netbar_matrix_screen_attached = $attached;
    $netbar_matrix_screen_observed_change = $netbar_matrix_screen_socket_change;
}

sub netbar_matrix_screen_attach_watch_start {
    return unless defined($ENV{STY}) && length($ENV{STY});
    return if defined $netbar_matrix_screen_attach_watch_tag;

    $netbar_matrix_screen_attached = netbar_matrix_screen_attached_state();
    $netbar_matrix_screen_observed_change = $netbar_matrix_screen_socket_change;
    $netbar_matrix_screen_attach_watch_tag = Irssi::timeout_add(
        500,
        'netbar_matrix_screen_attach_tick',
        0,
    );
}

sub netbar_matrix_screen_attach_watch_stop {
    Irssi::timeout_remove($netbar_matrix_screen_attach_watch_tag)
        if defined $netbar_matrix_screen_attach_watch_tag;
    Irssi::timeout_remove($netbar_matrix_screen_attach_recover_tag)
        if defined $netbar_matrix_screen_attach_recover_tag;
    undef $netbar_matrix_screen_attach_watch_tag;
    undef $netbar_matrix_screen_attach_recover_tag;
    undef $netbar_matrix_screen_attached;
    undef $netbar_matrix_screen_socket_change;
    undef $netbar_matrix_screen_observed_change;
    $netbar_matrix_screen_socket_path = '';
}

# Separate Screen permission for input only; startup keeps its original gate.
sub netbar_matrix_input_effects_allowed {
    return 0 unless matrix_motion_allowed();
    return netbar_matrix_raw_effects_allowed()
        || (netbar_matrix_in_screen()
            && Irssi::settings_get_bool('matrix_screen_input_enabled'));
}

# Store only a one-cell input location. Never retain typed text.
my $matrix_pending_glyph;
sub netbar_matrix_input_commit {
    my $request = $matrix_pending_glyph or return;
    undef $matrix_pending_glyph;
    return if $matrix_privacy || $matrix_unloading || $netbar_matrix_running
        || defined($netbar_mouse_resize_tag) || time() > $request->[3];
    my $win = Irssi::active_win();
    return unless $win && $win->{_irssi} eq $request->[0];
    my $pos = eval { Irssi::gui_input_get_pos() };
    return unless defined($pos) && $pos == $request->[1];
    return if $request->[2] && (!$pos || !Irssi::settings_get_bool('matrix_input_enabled'));
    netbar_matrix_input_paint_glyph($request->[2]);
    return unless $netbar_matrix_input_overlay_active;
    my $hold = $request->[2] ? Irssi::settings_get_int('matrix_input_flash_ms') : 80;
    $hold = 35 if !defined($hold) || $hold < 20;
    $hold = 120 if $hold > 120;
    $netbar_matrix_input_timer_tag = Irssi::timeout_add_once(
        $hold, 'netbar_matrix_input_finish', 0,
    );
}

sub netbar_matrix_input_paint_glyph {
    my ($previous_cell) = @_;
    return unless netbar_matrix_input_effects_allowed() && -t STDERR;
    my $glyph = netbar_matrix_input_random_glyph();
    # A real key has already advanced the cursor. The manual preview still
    # uses the current cell. Save and restore the cursor in both cases.
    my $back = $previous_cell ? "\e[1D" : '';
    $netbar_matrix_input_overlay_active = netbar_matrix_write(
        "\e7" . $back . "\e[" . matrix_accent_ansi() . "m" . $glyph . "\e[0m\e8"
    );
}

sub netbar_matrix_input_finish {
    undef $netbar_matrix_input_timer_tag;
    return unless $netbar_matrix_input_overlay_active;
    $netbar_matrix_input_overlay_active = 0;
    Irssi::statusbar_items_redraw('input');
}

sub netbar_matrix_input_clear_flash {
    matrix_cancel_paint('glyph') if $matrix_pending_glyph;
    undef $matrix_pending_glyph;
    Irssi::timeout_remove($netbar_matrix_input_timer_tag)
        if defined $netbar_matrix_input_timer_tag;
    netbar_matrix_input_finish();
}

sub netbar_matrix_input_cancel {
    netbar_matrix_input_clear_flash();
    $netbar_matrix_input_escape_state = 0;
    $netbar_matrix_input_escape_prefix = '';
    $netbar_matrix_input_escape_buffer = '';
    $netbar_matrix_input_bracketed_paste = 0;
    $netbar_matrix_input_last_physical_time = 0;
    $netbar_matrix_input_burst_count = 0;
    $netbar_matrix_input_burst_started = 0;
    $netbar_matrix_input_paste_until = 0;
}

sub netbar_matrix_input_flash {
    my ($where) = @_;
    undef $netbar_matrix_input_timer_tag;
    return if $matrix_unloading || $netbar_matrix_running;
    return unless Irssi::settings_get_bool('matrix_input_enabled');
    my $win = Irssi::active_win();
    return unless $win && ($win->{_irssi} // '') eq $where->[0];
    my $pos = eval { Irssi::gui_input_get_pos() };
    return unless defined($pos) && $pos == $where->[1];
    return if $matrix_privacy || !$pos || !netbar_matrix_input_effects_allowed();
    $matrix_pending_glyph = [$where->[0],$pos,1,time()+0.045];
    netbar_matrix_input_commit() unless matrix_defer_paint('glyph',1);
}

sub netbar_matrix_input_key_hook {
    my ($key) = @_;
    return unless defined $key;
    if (matrix_away_typing() && $netbar_mouse_status == -1 && $netbar_mouse_sgr_status == -1) {
        my $code=netbar_mouse_key_value($key) // -1;
        if ($code==3 || $code==7) {
            Irssi::signal_stop();
            matrix_menu_back();
        }
        return;
    }
    if (matrix_profile_typing() && $netbar_mouse_status == -1 && $netbar_mouse_sgr_status == -1) {
        return if matrix_profile_name_key(netbar_mouse_key_value($key));
        return;
    }
    if ($matrix_privacy && !$matrix_unloading && $netbar_mouse_status == -1
            && $netbar_mouse_sgr_status == -1) {
        matrix_defer_paint('cursor',1);
        my $code = netbar_mouse_key_value($key) // -1;
        if ($code == 13 || $code == 10) {
            Irssi::signal_stop();
            my $input = Irssi::parse_special('$L') // '';
            Irssi::gui_input_set('');
            matrix_private_control($input);
            return;
        }
    }
    if ($netbar_matrix_running && !$matrix_privacy && !$matrix_unloading
        && $netbar_mouse_status == -1 && $netbar_mouse_sgr_status == -1) {
        my $code=netbar_mouse_key_value($key) // -1;
        # Leave escape sequences to Irssi and the mouse parser. Never
        # consume or replay the key that ends the visual transition.
        netbar_matrix_finish() if $code >= 32 || $code == 13 || $code == 10;
    }
    # A new keystroke invalidates the previous cell even for arrows, Enter,
    # paste and shortcuts. Let the native keyboard handler consume it once.
    netbar_matrix_input_clear_flash() if defined($netbar_matrix_input_timer_tag) || $matrix_pending_glyph;
    return if $matrix_unloading || !netbar_matrix_input_effects_allowed();
    return unless Irssi::settings_get_bool('matrix_input_enabled');
    return if $netbar_matrix_running;

    # Mouse escape-sequence payload belongs entirely to the mouse parser.
    return if $netbar_mouse_status != -1 || $netbar_mouse_sgr_status != -1;

    # Irssi/terminal combinations differ here: some provide a numeric byte,
    # while TermX-like clients may provide the literal character. Preserve
    # uppercase letters instead of coercing them to zero with int('A').
    my $numeric_key = netbar_mouse_key_value($key);
    return unless defined $numeric_key;
    $key = $numeric_key;

    # Do not mistake terminal escape sequences (arrows, Alt bindings, function
    # keys) for printable text. Track CSI long enough to recognize standard
    # bracketed-paste markers as well, while still passing every byte to Irssi.
    if ($key == 27) {
        $netbar_matrix_input_escape_state = 1;
        $netbar_matrix_input_escape_prefix = '';
        $netbar_matrix_input_escape_buffer = '';
        return;
    }
    if ($netbar_matrix_input_escape_state == 1) {
        if ($key == ord('[') || $key == ord('O')) {
            $netbar_matrix_input_escape_state = 2;
            $netbar_matrix_input_escape_prefix = chr($key);
            $netbar_matrix_input_escape_buffer = '';
        }
        else {
            $netbar_matrix_input_escape_state = 0;
            $netbar_matrix_input_escape_prefix = '';
            $netbar_matrix_input_escape_buffer = '';
        }
        return;
    }
    if ($netbar_matrix_input_escape_state == 2) {
        my $char = chr($key & 0xff);
        if (length($netbar_matrix_input_escape_buffer) < 31) {
            $netbar_matrix_input_escape_buffer .= $char;
        }
        else {
            $netbar_matrix_input_escape_state = 0;
            $netbar_matrix_input_escape_prefix = '';
            $netbar_matrix_input_escape_buffer = '';
            return;
        }

        if ($key >= 0x40 && $key <= 0x7e) {
            if ($netbar_matrix_input_escape_prefix eq '['
                && $netbar_matrix_input_escape_buffer eq '200~') {
                $netbar_matrix_input_bracketed_paste = 1;
                $netbar_matrix_input_burst_count = 0;
                $netbar_matrix_input_burst_started = 0;
                $netbar_matrix_input_paste_until = 0;
            }
            elsif ($netbar_matrix_input_escape_prefix eq '['
                && $netbar_matrix_input_escape_buffer eq '201~') {
                $netbar_matrix_input_bracketed_paste = 0;
                $netbar_matrix_input_last_physical_time = 0;
                $netbar_matrix_input_burst_count = 0;
                $netbar_matrix_input_burst_started = 0;
                $netbar_matrix_input_paste_until = 0;
            }
            $netbar_matrix_input_escape_state = 0;
            $netbar_matrix_input_escape_prefix = '';
            $netbar_matrix_input_escape_buffer = '';
        }
        return;
    }

    # While a terminal explicitly marks bracketed paste, let Irssi consume the
    # bytes natively. No heuristic or animation is needed in this mode.
    return if $netbar_matrix_input_bracketed_paste;

    # Animate ordinary single-cell ASCII only. Never paint a partial UTF-8
    # character, a control key or a space.
    if ($key < 33 || $key > 126) {
        $netbar_matrix_input_last_physical_time = 0;
        $netbar_matrix_input_burst_count = 0;
        $netbar_matrix_input_burst_started = 0;
        $netbar_matrix_input_paste_until = 0;
        return;
    }

    # Fallback for terminals which do not expose bracketed paste to Irssi Perl.
    # Six printable bytes inside one 80 ms window is far beyond normal human
    # typing but still catches paste streams slowed down by SSH/terminal layers.
    if (Irssi::settings_get_bool('matrix_input_paste_bypass')) {
        my $now = time();
        if ($netbar_matrix_input_paste_until > $now) {
            $netbar_matrix_input_paste_until = $now + 0.150;
            $netbar_matrix_input_last_physical_time = $now;
            return;
        }

        $netbar_matrix_input_last_physical_time = $now;
        if (!$netbar_matrix_input_burst_started
            || ($now - $netbar_matrix_input_burst_started) * 1000.0 > 80.0) {
            $netbar_matrix_input_burst_started = $now;
            $netbar_matrix_input_burst_count = 1;
        }
        else {
            $netbar_matrix_input_burst_count++;
        }

        if ($netbar_matrix_input_burst_count >= 6) {
            $netbar_matrix_input_paste_until = $now + 0.150;
            $netbar_matrix_input_burst_count = 0;
            $netbar_matrix_input_burst_started = 0;
            return;
        }
    }

    # Let Irssi process the original key and flush its own drawing first.
    # Only paint if the same window and a one-cell advance are visible then.
    my $window = Irssi::active_win();
    return unless $window && $window->{_irssi};
    my $pos = eval { Irssi::gui_input_get_pos() };
    return unless defined($pos) && $pos >= 0;
    $netbar_matrix_input_timer_tag = Irssi::timeout_add_once(
        10, 'netbar_matrix_input_flash', [$window->{_irssi}, $pos + 1],
    );
}

sub netbar_matrix_input_manual_test {
    unless (netbar_matrix_input_effects_allowed()) {
        Irssi::print('Matrix: GNU Screen uses native input; raw glyph effects are paused.');
        return 0;
    }
    return unless -t STDERR;
    netbar_matrix_input_clear_flash();
    my $win = Irssi::active_win() or return;
    my $pos = eval { Irssi::gui_input_get_pos() };
    return unless defined $pos;
    $matrix_pending_glyph = [$win->{_irssi},$pos,0,time()+0.10];
    netbar_matrix_input_commit() unless matrix_defer_paint('glyph',1);
}

# Observe /JOIN (and the common /J abbreviation) without replacing Irssi's
# native command. The JOIN is still sent immediately; the Matrix overlay simply
# covers the terminal while the server completes it. At the end, the existing
# Matrix finish path focuses the joined channel when it already exists.
sub netbar_matrix_join_target {
    my ($data, $server, $witem) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;
    return unless length $data;

    my @args = grep { length } split /\s+/, $data;
    my $target_server = $server;
    my $channel_token = '';

    while (@args) {
        my $arg = shift @args;
        if (lc($arg) eq '-server' && @args) {
            my $tag = shift @args;
            my $resolved = Irssi::server_find_tag($tag);
            return unless $resolved;
            $target_server = $resolved;
            next;
        }
        if ($arg eq '--') {
            $channel_token = shift(@args) // '';
            last;
        }
        if ($arg =~ /^-(.+)/) {
            # Native /JOIN uses -<server tag>. Ignoring it animates/focuses a
            # same-named channel on the current connection after JOIN finishes.
            next if lc($arg) eq '-window' || lc($arg) eq '-invite';
            my $resolved = Irssi::server_find_tag($1);
            return unless $resolved; # let Irssi report an unknown option/tag
            $target_server = $resolved;
            next;
        }
        $channel_token = $arg;
        last;
    }

    return unless length $channel_token;
    my ($channel) = split /,/, $channel_token, 2;
    return unless defined($channel) && length($channel);
    return if $channel eq '0';
    return if $channel =~ /[\x00-\x20\x7f]/;

    $target_server ||= $witem->{server} if $witem && $witem->{server};
    $target_server ||= eval { Irssi::active_server() };
    return unless $target_server;

    my $is_channel = eval { $target_server->ischannel($channel) };
    $is_channel = ($channel =~ /^[#&+!]/) ? 1 : 0 if !defined $is_channel;
    return unless $is_channel;

    return ($target_server, $channel);
}

sub netbar_matrix_command_join_transition {
    return 0 unless matrix_motion_allowed();
    my ($data, $server, $witem) = @_;
    undef $netbar_matrix_pending_join;
    return unless Irssi::settings_get_bool('matrix_enabled');
    return unless netbar_matrix_transition_mode() eq 'join';
    my ($srv, $channel) = netbar_matrix_join_target($data, $server, $witem);
    return unless $srv && defined $channel;
    netbar_matrix_finish() if $netbar_matrix_running;
    my $mention = $matrix_mentions{netbar_channel_key($srv, $channel)};
    return if $mention && $mention->{count};
    $netbar_matrix_pending_join = [
        matrix_connection_identity($srv), matrix_irc_casefold($srv, $channel), time() + 3,
    ];
}

# Irssi selects the new view during JOIN. Never cover the previous channel
# while waiting for the server or animate a namesake on another connection.
sub netbar_matrix_focus_changed {
    my ($win) = @_;
    netbar_matrix_finish() if $netbar_matrix_running
        && matrix_visual_window_key($win) ne $netbar_matrix_effect->{window};
    my $pending = $netbar_matrix_pending_join or return;
    if (time() > $pending->[2] || !Irssi::settings_get_bool('matrix_enabled')
        || netbar_matrix_transition_mode() ne 'join') {
        undef $netbar_matrix_pending_join;
        return;
    }
    my $item = $win ? $win->{active} : undef;
    return unless netbar_item_kind($item) eq 'CHANNEL' && $item->{server};
    return unless matrix_connection_identity($item->{server}) eq $pending->[0]
        && matrix_irc_casefold($item->{server}, $item->{name}) eq $pending->[1];
    undef $netbar_matrix_pending_join;
    netbar_matrix_begin($item->{name});
}

sub netbar_matrix_startup_tick {
    undef $netbar_matrix_startup_timer_tag;

    # No focus change at startup.
    netbar_matrix_begin('');
}

sub netbar_matrix_schedule_startup {
    return 0 unless matrix_motion_allowed();
    Irssi::timeout_remove($netbar_matrix_startup_timer_tag)
        if $netbar_matrix_startup_timer_tag;

    # Let the initial layout and its first 250 ms stabilisation pass complete
    # before temporarily covering the terminal with the Matrix overlay.
    $netbar_matrix_startup_timer_tag = Irssi::timeout_add_once(
        350,
        'netbar_matrix_startup_tick',
        0,
    );
}

# The Inbox is a view of existing alert records, not another message log.
# Only the first unread excerpt is retained. Never keep native item pointers
# between redraws, or use a saved window number to dispatch a click.
sub matrix_inbox_preview {
    my ($text) = @_;
    $text = eval { Irssi::strip_codes($text // '') } // ($text // '');
    $text = netbar_plain_dynamic_text($text);
    $text =~ s/[\x{202a}-\x{202e}\x{2066}-\x{2069}]//g;
    return substr($text, 0, 144);
}

sub matrix_inbox_entries {
    my ($mode) = @_;
    my @items;
    for my $record (matrix_pm_unread_records()) {
        next unless $record->{count} && !defined($record->{refnum_hint});
        my $item = pmu_entry_query($record);
        next unless $item && matrix_connection_is_current($item->{server});
        push @items, { item => $item, kind => 'PM', stamp => $record->{first},
            count => $record->{count}, name => $record->{nick},
            preview => $record->{preview}, priority => 0 };
    }
    for my $item (Irssi::channels()) {
        my $server = $item->{server};
        next unless $item->{joined} && $server;
        my $key = netbar_channel_key($server, $item->{name});
        my $mention = $matrix_mentions{$key};
        my $count = $channel_unread_count{$key};
        next unless $mention || ($mode eq 'all' && $count);
        next if netbar_channel_is_muted($server, $item->{name});
        my $hidden = exists $matrix_hidden_channels{$key};
        my $preview = $mention ? ($mention->{first_nick} // '') . ': ' . ($mention->{preview} // '') : '';
        push @items, { item => $item, kind => $mention ? '@' : '#',
            stamp => $mention ? $mention->{first} : $message_activity{$key},
            priority => $mention ? 0 : 1, count => $mention ? $mention->{count} : $count,
            name => $hidden ? $matrix_hidden_label : $item->{name},
            preview => $hidden ? '' : $preview };
    }
    for my $e (@items) {
        my $window = eval { $e->{item}->window() };
        $e->{number} = $window ? int($window->{refnum} // 0) : 0;
        $e->{id} = netbar_focus_identity($e->{item});
        $e->{stamp} ||= 0;
    }
    return sort { $a->{priority} <=> $b->{priority} || $a->{stamp} <=> $b->{stamp}
        || $a->{number} <=> $b->{number} } grep { $_->{number} && length $_->{id} } @items;
}

sub matrix_panel_line {
    my ($width, $text, $colour, $hit) = @_;
    my $plain = matrix_text_truncate_cells(netbar_plain_dynamic_text($text), $width);
    return { key => 'matrix_panel', text => '%0' . $colour . netbar_format_dynamic_text($plain),
        plain_length => matrix_text_width($plain), mouse_kind => $hit ? 'panel' : '', panel_hit => $hit };
}

# Irssi 1.4 stores the format and expands it again at redraw time. Stash
# only the author on genuine plain public formats. No message is reprinted,
# no IRC formatting reaches logs and native mention/highlight styles win.
my @matrix_nick_palettes = qw(mixed style classic neon ice amber off);
my @matrix_nick_colours = qw(auto green pink cyan gold violet red blue white);
my %matrix_nick_swatches = (
    green=>[83,'%G'], pink=>[205,'%M'], cyan=>[87,'%C'], gold=>[220,'%Y'],
    violet=>[141,'%M'], red=>[203,'%R'], blue=>[75,'%B'], white=>[231,'%W'],
);
my %matrix_nick_tones = (
    classic => [[40,83,119,157,48,121,191,86], [qw(%g %G %C %Y %W)]],
    neon    => [[46,201,51,226,129,213,118,45], [qw(%G %M %C %Y %B %R)]],
    ice     => [[75,87,111,153,122,117,195,159], [qw(%B %C %W %c)]],
    amber   => [[208,221,215,229,173,214,223,180], [qw(%y %Y %R %W)]],
    minimal => [[248,252,255], [qw(%w %W)]],
);
# Start with bright, contrasting shades, then walk the terminal colour
# cube in a permutation. Drop the darkest shades on the black background.
sub matrix_mixed_pool {
    return qw(%G %M %C %Y %B %R %c %W %m %g %y %r %w) unless $matrix_has_palette;
    my @pool=(81,215,147,220,83,205,117,208,156,111,204,159,
        179,141,48,210,75,229,169,121,69,223,213,44,
        191,177,87,203,153,118,218,39,186,171,114,231);
    my %used=map { $_=>1 } @pool;
    my @rgb=(0,95,135,175,215,255);
    my @dimmer;
    for my $i (0..215) {
        my $j=($i*89+37)%216;
        next if $used{16+$j};
        my ($r,$g,$b)=@rgb[int($j/36),int($j/6)%6,$j%6];
        my $light=3*$r+6*$g+$b;
        next if $light < 475 && $r<175 && $b<175;
        if ($light<1000) { push @dimmer,16+$j; }
        else { push @pool,16+$j; }
    }
    return map { matrix_colour_code($_) } (@pool,@dimmer);
}
my @matrix_mix_pool = matrix_mixed_pool();
my $matrix_pool_extended = $matrix_has_palette;
my (%matrix_mix_rooms, %matrix_mix_reserved, $matrix_mix_seq);
my ($matrix_nick_palette,%matrix_nick_custom,%matrix_nick_escapes);
sub matrix_nick_colours_read {
    if ($matrix_pool_extended != $matrix_has_palette) {
        $matrix_pool_extended=$matrix_has_palette;
        @matrix_mix_pool=matrix_mixed_pool();
        %matrix_mix_rooms=();
        %matrix_nick_escapes=();
    }
    my $p = lc(Irssi::settings_get_str('matrix_nick_colours') // '');
    $matrix_nick_palette = (grep { $_ eq $p } @matrix_nick_palettes) ? $p : 'off';
    %matrix_nick_custom = ();
    %matrix_mix_reserved = ();
    for my $item (split / +/, Irssi::settings_get_str('matrix_nick_overrides') // '') {
        next unless $item =~ /\A([0-9a-f]{2,1024})=([a-z]+)\z/ && exists $matrix_nick_swatches{$2};
        my ($key,$colour) = ($1,$2);
        $matrix_nick_custom{$key} = $colour;
        my ($network) = split /\0/, pack('H*',$key), 2;
        $matrix_mix_reserved{$network}{matrix_nick_swatch($colour)} = 1 if length $network;
    }
}
matrix_nick_colours_read();

sub matrix_nick_colour_key {
    my ($server,$nick) = @_;
    my $key = lc($server->{chatnet} || $server->{tag} || '') . "\0" . matrix_irc_casefold($server,$nick);
    utf8::encode($key) if utf8::is_utf8($key);
    return unpack('H*',$key);
}
sub matrix_nick_swatch {
    my ($name) = @_;
    my $swatch = $matrix_nick_swatches{$name} or return '%W';
    return $matrix_has_palette ? matrix_colour_code($swatch->[0]) : $swatch->[1];
}
# Only scalar keys and colour codes are retained. The per-room queue
# bounds memory during nick churn, even if a channel is never closed.
sub matrix_mixed_nick_tone {
    my ($server,$nick,$target,$passive) = @_;
    my $network = lc($server->{chatnet} || $server->{tag} || '');
    utf8::encode($network) if utf8::is_utf8($network);
    my $room = $network . "\0" . matrix_irc_casefold($server,$target);
    my $name = matrix_irc_casefold($server,$nick);
    my $state = $matrix_mix_rooms{$room};
    if (!$state) {
        if (keys(%matrix_mix_rooms) >= 64) {
            my ($oldest) = sort { $matrix_mix_rooms{$a}{seen} <=> $matrix_mix_rooms{$b}{seen} }
                           keys %matrix_mix_rooms;
            delete $matrix_mix_rooms{$oldest};
        }
        $state = $matrix_mix_rooms{$room} = {names=>{}, queue=>[], used=>{}};
    }
    $state->{seen} = ++$matrix_mix_seq;
    my $reserved = $matrix_mix_reserved{$network};
    my $tone = $state->{names}{$name};
    if (!defined($tone) || ($reserved && $reserved->{$tone})) {
        if (!defined $tone) {
            my $queue = $state->{queue};
            # List repaints must never evict a speaker or rotate the pool.
            if ($passive && @$queue >= 512) {
                my $h = 5381;
                $h = (($h * 33) ^ $_) & 0xffffffff for unpack('C*',$name);
                return $matrix_mix_pool[$h % @matrix_mix_pool];
            }
            delete $state->{names}{shift @$queue} if @$queue >= 512;
            push @$queue, $name;
        }
        # Prefer every unused colour before reusing the least recently seen.
        # Manual choices take priority and never consume the entire pool.
        undef $tone;
        for my $candidate (@matrix_mix_pool) {
            next if $reserved && $reserved->{$candidate};
            if (!exists $state->{used}{$candidate}) {
                $tone = $candidate;
                last;
            }
            $tone = $candidate if !defined($tone)
                || $state->{used}{$candidate} < $state->{used}{$tone};
        }
        $tone //= $matrix_mix_pool[0];
        $state->{names}{$name} = $tone;
        # New list entries consume a turn even when a shade is reused.
        # Repainting an existing entry must leave the order unchanged.
        $state->{used}{$tone} = $matrix_mix_seq;
    }
    return $tone;
}

sub matrix_public_palette { return $matrix_nick_palette; }
sub matrix_public_nick_tone {
    my ($server,$nick,$target,$list_mode) = @_;
    if (%matrix_nick_custom) {
        my $choice = $matrix_nick_custom{matrix_nick_colour_key($server,$nick)};
        return matrix_nick_swatch($choice) if defined $choice;
    }
    return matrix_mixed_nick_tone($server,$nick,$target,$list_mode) if $matrix_nick_palette eq 'mixed' || ($list_mode // '') eq 'mixed';
    my $palette = $matrix_nick_palette eq 'style' ? $matrix_style : $matrix_nick_palette;
    my $tones = $matrix_nick_tones{$palette} or return;
    my $pool = $tones->[$matrix_has_palette ? 0 : 1];
    my $h = 5381;
    $h = (($h * 33) ^ $_) & 0xffffffff for unpack('C*',matrix_irc_casefold($server,$nick));
    my $n = $pool->[$h % @$pool];
    return $matrix_has_palette ? matrix_colour_code($n) : $n;
}
sub matrix_public_nick_stash {
    my (undef,$module,$dest,$fmt,$nick) = @_;
    return unless ($module // '') eq 'fe-common/core' && ($fmt // '') =~ /\Apubmsg(?:_channel)?\z/
        && $dest && $dest->{server} && ($dest->{level} & Irssi::MSGLEVEL_PUBLIC())
        && defined($nick) && $nick =~ /\A[^\s\x00-\x1f\x7f<>:]{1,128}\z/;
    $dest->meta_stash('matrix-public-author',$nick) if $dest->can('meta_stash');
}
sub matrix_public_nick_render {
    my ($dest,$text,$meta) = @_;
    return if $matrix_unloading || $matrix_nick_palette eq 'off' || !$meta
        || !defined($meta->{'matrix-public-author'}) || ref($text) ne 'SCALAR'
        || !$dest || !$dest->{server} || !($dest->{level} & Irssi::MSGLEVEL_PUBLIC())
        || ($dest->{level} & Irssi::MSGLEVEL_HILIGHT());
    my $nick = $meta->{'matrix-public-author'};
    # Only the leading <mode author> field, never a name in the body.
    # Strip native control codes for the check, preserve all original bytes.
    my $plain = Irssi::strip_codes($$text);
    return unless $plain =~ /\A(<\/?[~&@%+ ]? *)\Q$nick\E(?=[:>])/;
    my $lead = $1;
    my $at = index($$text,$nick);
    while ($at >= 0 && $at < 256) {
        my $probe = $$text;
        substr($probe,$at,length($nick),'!');
        if (Irssi::strip_codes($probe) eq $lead . '!' . substr($plain,length($lead)+length($nick))) {
            my $tone = matrix_public_nick_tone($dest->{server},$nick,$dest->{target}) or return;
            my $start = $matrix_nick_escapes{$tone} //= Irssi::format_string_expand($tone);
            my $end = $matrix_nick_escapes{'%n'} //= Irssi::format_string_expand('%n');
            substr($$text,$at,length($nick),$start . $nick . $end);
            return;
        }
        $at = index($$text,$nick,$at+1);
    }
}
sub matrix_ansi_cube {
    my ($tone)=@_;
    return '38;5;'.(16 + 36 * ($1-1) + index('0123456789abcdefghijklmnopqrstuvwxyz',$2))
        if $tone =~ /\A%X([1-6])([0-9a-z])\z/;
    return;
}

# With TERM=screen, Irssi may quantize the extended palette even when
# Screen forwards 256 colours. Only an explicit override enables this
# pass. Never replay a message, cache coordinates, or paint in Privacy.
sub matrix_author_enabled {
    return $matrix_colour_mode eq '256' && !$matrix_term_palette && !$matrix_unload_started
        && !$matrix_privacy && !$matrix_unloading && !$netbar_matrix_running
        && ($matrix_nick_palette // 'off') ne 'off';
}
sub matrix_author_queue {
    return if defined($matrix_author_timer) || !matrix_author_enabled();
    if (my $win=shift) {
        my $active=Irssi::active_win();
        return unless $active && ($win->{_irssi}//'') eq $active->{_irssi};
    }
    $matrix_author_timer=Irssi::timeout_add_once(55,'matrix_author_ready',0);
}
sub matrix_author_ready {
    undef $matrix_author_timer;
    matrix_defer_paint('authors',1) if matrix_author_enabled();
}
sub matrix_author_run {
    my ($win,$line,$row,$f)=@_;
    my $level=$line->{info}{level}//0;
    return '' if !($level & Irssi::MSGLEVEL_PUBLIC()) || ($level & Irssi::MSGLEVEL_HILIGHT());
    my $format=$line->get_format();
    return '' unless $format && ($format->{format}//'') =~ /\Apubmsg(?:_channel)?\z/;
    my $span=matrix_chat_author_span($win,$line,$format) or return '';
    my $nick=$span->{nick};
    return '' unless $span->{source}{_irssi} eq $f->{item}
        && $nick =~ /\A[!-~]{1,128}\z/ && $span->{display} =~ /\A( *)\Q$nick\E *\z/;
    my $x=$span->{start}+length($1);
    return '' if $x+length($nick) >= $f->{width} || $span->{end} > $f->{width};
    my $tone=matrix_public_nick_tone($span->{server},$nick,$span->{target},'follow') // '';
    my $ansi=matrix_ansi_cube($tone) or return '';
    return "\e[0;".$ansi."m\e[".(3+$row).';'.($f->{left}+1+$x).'H'.$nick;
}
# The colour and effect passes can format many lines in one callback.
# If terminal input is already queued, give Irssi a chance to dispatch it.
# Poll only for readiness. Never read or decode the input here.
sub matrix_render_input_waiting {
    local $!;
    my $fd = fileno(STDIN);
    return 0 unless defined $fd && $fd >= 0 && -t STDIN;
    my $read = '';
    vec($read, $fd, 1) = 1;
    return (select($read, undef, undef, 0) // 0) > 0;
}

my $matrix_author_retry_view;
sub matrix_author_paint {
    return unless matrix_author_enabled() && !$netbar_sidebar_layout_guard
        && $netbar_sidebar_layout_ready && !$matrix_refresh_freeze_depth
        && !defined($netbar_mouse_resize_tag) && !$force_layout
        && Irssi::settings_get_bool('scrollback_format');
    return if defined($netbar_matrix_screen_attached) && !$netbar_matrix_screen_attached;
    my $f=matrix_overlay_view() or return;
    my $win=Irssi::active_win() or return;
    my $v=$f->{view};
    my ($row,$guard,$sub,$out)=(0,0,$v->{subline}//0,'');
    my $line=$v->{startline};
    my $can_yield = !defined($matrix_author_retry_view) || $matrix_author_retry_view ne $f->{id};
    undef $matrix_author_retry_view;
    while ($line && $row < $f->{height}) {
        # No partial output and no old coordinates or line handles survive.
        # Retry once on the current view, even under continuous typing.
        if ($can_yield && ($guard % 4) == 0 && matrix_render_input_waiting()) {
            $matrix_author_retry_view = $f->{id};
            matrix_author_queue();
            return;
        }
        return if ++$guard > 2048;
        unless (($line->{info}{level}//0) & $v->{hidden_level}) {
            my $cache=$v->get_line_cache($line);
            return unless $cache && $cache->{count}>0;
            my $rows=$cache->{count}-$sub;
            $out.=matrix_author_run($win,$line,$row,$f) unless $sub;
            $row+=$rows if $rows>0;
        }
        $sub=0;
        $line=$line->next();
    }
    return unless length($out) && defined($v->{ypos}) && $row==$v->{ypos}+1;
    netbar_matrix_write("\e7".$out."\e[0m\e8");
}

my %matrix_nick_repaint;
sub matrix_nick_colours_focus {
    matrix_author_queue();
    return if !%matrix_nick_repaint || $matrix_unloading || $matrix_privacy
        || $netbar_matrix_running || $netbar_sidebar_layout_guard;
    my $w = Irssi::active_win();
    return unless $w && $w->{active} && ($w->{active}{type} // '') eq 'CHANNEL';
    return unless delete $matrix_nick_repaint{matrix_visual_window_key($w)};
    Irssi::command('^scrollback redraw');
    nicklist_screen_after_redraw();
}
sub matrix_nick_colours_refresh {
    matrix_nick_colours_read();
    return if $matrix_unloading;
    nicklist_schedule_rebuild() if defined &nicklist_schedule_rebuild;
    # No window, server or channel objects are retained across callbacks.
    %matrix_nick_repaint = map { matrix_visual_window_key($_) => 1 } Irssi::windows();
    matrix_nick_colours_focus();
}
sub matrix_command_nick_colours {
    my $choice = lc($_[0] // '');
    return if $matrix_privacy;
    if (grep { $_ eq $choice } @matrix_nick_palettes) {
        matrix_setting_str('matrix_nick_colours',$choice);
        matrix_nick_colours_refresh();
        return if $matrix_menu_applying;
    }
    netbar_navigation_notice("MATRIX: Nick colours $matrix_nick_palette. /matrix nickcolors " . join('|',@matrix_nick_palettes));
}
sub matrix_nick_colour_override {
    my ($server,$nick,$choice) = @_;
    my $key = matrix_nick_colour_key($server,$nick);
    if ($choice eq 'auto') { delete $matrix_nick_custom{$key}; }
    elsif (exists $matrix_nick_swatches{$choice}) { $matrix_nick_custom{$key} = $choice; }
    else { return; }
    matrix_setting_str('matrix_nick_overrides',join ' ',map { "$_=$matrix_nick_custom{$_}" } sort keys %matrix_nick_custom);
    matrix_nick_colours_refresh();
    netbar_navigation_notice('MATRIX: Nick colours are off. Select a palette under Nicknames > Nick colours.')
        if $matrix_nick_palette eq 'off';
}

sub matrix_nick_colour_rows {
    my ($server,$nick) = @_;
    my $key = matrix_nick_colour_key($server,$nick);
    my $current = $matrix_nick_custom{$key} // 'auto';
    return map { ["colour_$_", ($_ eq $current ? '[x] ' : '[ ] ') . ucfirst($_),
            matrix_nick_swatch($_)] } @matrix_nick_colours;
}

# Quick settings use existing MATRIX handlers. Rows contain only local keys,
# never IRC data, native pointers, Perl callbacks or executable command text.
# Route WHOIS locally after native alias expansion. Keep the native command
# and native format arguments. No reply is ever parsed as input or a command.
our $matrix_whois_routing;
sub matrix_whois_output {
    return lc(Irssi::settings_get_str('matrix_whois_output') // '') eq 'active' ? 'active' : 'status';
}
sub matrix_command_whois {
    my ($choice) = @_;
    return if $matrix_privacy || $matrix_unloading;
    if ($choice =~ /\A(?:status|active)\z/) {
        matrix_setting_str('matrix_whois_output',$choice);
    }
    return if $matrix_menu_applying;
    netbar_navigation_notice('MATRIX: WHOIS output (local only) '.matrix_whois_output().'. /matrix whois status | active');
}
sub matrix_whois_key {
    my ($s,$nick) = @_;
    return matrix_connection_identity($s)."\0".matrix_irc_casefold($s,$nick);
}
sub matrix_whois_manual {
    my ($args,$server,$item) = @_;
    return if $matrix_whois_routing || $matrix_unloading || $matrix_privacy;
    my @arg = split ' ', ($args // '');
    if (@arg && $arg[0] =~ /\A-([^\s,]+)\z/) {
        $server = Irssi::server_find_tag($1) or return;
        shift @arg;
    }
    return unless $server && $server->{connected} && (@arg == 1 || @arg == 2);
    my $window = Irssi::active_win() or return;
    my $key = matrix_visual_window_key($window);
    my $focus = $window->{active} ? netbar_focus_identity($window->{active}) : '';
    my $now = time();
    delete $matrix_whois_pending{$_}
        for grep { $matrix_whois_pending{$_}{until} <= $now } keys %matrix_whois_pending;
    for my $nick (split /,/, $arg[-1]) {
        last if keys(%matrix_whois_pending) >= 64;
        next unless $nick =~ /\A[^\s\x00-\x1f\x7f,*?:]{1,128}\z/;
        my $index = matrix_whois_key($server,$nick);
        # Never move an earlier reply to a later request's window.
        next if exists $matrix_whois_pending{$index};
        $matrix_whois_pending{$index} = {
            until => $now + 30, focus => $focus,
            manual => matrix_whois_output() eq 'active' ? $key : ''
        };
    }
}
sub matrix_whois_request {
    my ($ch,$nick) = @_;
    my $s = $ch->{server};
    my $now = time();
    delete $matrix_whois_pending{$_}
        for grep { $matrix_whois_pending{$_}{until} <= $now } keys %matrix_whois_pending;
    my $key = matrix_whois_key($s,$nick);
    # Replies carry nick and connection, but no window or request ID.
    return if exists $matrix_whois_pending{$key};
    return netbar_navigation_notice('MATRIX: Please wait for pending WHOIS replies.')
        if keys(%matrix_whois_pending) >= 64;
    $matrix_whois_pending{$key} = {
        until => $now + 30, channel => $ch->{name},
        focus => matrix_whois_output() eq 'active' ? netbar_focus_identity($ch) : ''
    };
    # Standard /WII expansion. Target the nick's own server even if a
    # local alias is missing or redefined. Keep the clicked connection.
    local $matrix_whois_routing = 1;
    $s->command("whois $nick $nick");
}
sub matrix_whois_done {
    my ($s,$data) = @_;
    return unless %matrix_whois_pending && $s && ($data // '') =~ /\A\S+ +(\S+)/;
    delete $matrix_whois_pending{matrix_whois_key($s,$1)};
}
sub matrix_whois_disconnect {
    my ($s) = @_;
    my $prefix = matrix_connection_identity($s)."\0";
    delete $matrix_whois_pending{$_} for grep { index($_,$prefix)==0 } keys %matrix_whois_pending;
}
sub matrix_whois_format {
    return if !%matrix_whois_pending || $matrix_whois_routing || $matrix_unloading;
    my (undef,$mod,$dest,$fmt,@args) = @_;
    return unless ($mod // '') eq 'fe-common/irc'
        && ($fmt // '') =~ /\A(?:whois(?:_\w+)?|end_of_whois|nick_away|no_such_nick)\z/
        && $dest && $dest->{server} && length($dest->{target} // '');
    my $s = $dest->{server};
    my $key = matrix_whois_key($s,$dest->{target});
    my $req = $matrix_whois_pending{$key} or return;
    if ($req->{until} <= time()) { delete $matrix_whois_pending{$key}; return; }
    $req->{started} = 1 if $fmt eq 'whois';
    return if $fmt eq 'nick_away' && !$req->{started};
    delete $matrix_whois_pending{$key} if $fmt eq 'end_of_whois' || $fmt eq 'no_such_nick';
    # Reacquire the live item on every line. A refnum may have been reused.
    my $win;
    if (exists $req->{manual}) {
        if (length $req->{manual}) {
            ($win) = grep { matrix_visual_window_key($_) eq $req->{manual} } Irssi::windows();
            if ($win) {
                my $identity = $win->{active} ? netbar_focus_identity($win->{active}) : '';
                undef $win if $identity ne $req->{focus};
            }
        }
    } elsif (length $req->{focus}) {
        my $ch = $s->channel_find($req->{channel});
        $win = $ch->window() if $ch && netbar_focus_identity($ch) eq $req->{focus};
    }
    my $level = $dest->{level};
    # NEVER strips the native timestamp and line prefix. NO_ACT preserves
    # both, without turning a local reply into new channel activity.
    if ($win) { $level |= Irssi::MSGLEVEL_NO_ACT(); }
    else {
        $win = Irssi::window_find_refnum(1) or return;
        return if matrix_visual_window_key($dest->{window}) eq matrix_visual_window_key($win);
    }
    # Re-emit the format, not a string with user-supplied percent codes.
    # Fall back to the original local print on older Irssi versions.
    local $matrix_whois_routing = 1;
    my $ok = eval {
        my $to = $s->format_create_dest($dest->{target},$level,$win);
        $to->printformat_module($mod,$fmt,@args);
        1;
    };
    Irssi::signal_stop() if $ok;
}

sub matrix_menu_bool {
    return Irssi::settings_get_bool($_[0]) ? 'on' : 'off';
}

sub matrix_menu_times {
    my ($key, @values) = @_;
    my $ms = Irssi::settings_get_int($key);
    push @values, $ms if $ms >= $values[0] && $ms <= $values[-1]
        && !grep { $_ == $ms } @values;
    return ($ms, [sort { $a <=> $b } @values]);
}

# Branch IDs and option values are local constants. Build only the
# requested group, both for displaying it and for validating a choice.
sub matrix_menu_sections {
    my ($branch) = @_;
    my $toggle = [qw(on off)];
    if ($branch eq 'home') {
        my @settings = (
            ['appearance', 'Appearance', '', []],
            ['sidebar', 'Sidebar', '', []],
            ['nicknames', 'Nicknames', '', []],
            ['list_options', 'Nicklist', '', []],
            ['effects', 'Effects', matrix_motion_allowed() ? '' : 'paused', []],
            ['away_options', 'Away', matrix_menu_bool('network_statusbars_auto_away_enabled'), []],
            ['cycle_options','Auto cycle',(Irssi::settings_get_bool('matrix_cycle_kick') || Irssi::settings_get_bool('matrix_cycle_alone')) ? 'on' : 'off',[]]);
        push @settings, ['screen_settings', 'GNU Screen', '', []] if length($ENV{STY} // '');
        return (
            ['SETTINGS', @settings],
            ['MESSAGES', ['inbox', 'Inbox'],
                ['close_read', 'Close read PMs', '', [qw(cancel close)]],
                ['close_all', 'Close all PMs', '', [qw(cancel close)]],
                ['guard', 'Msg Guard', matrix_menu_bool('prv_guard_enabled'), []]],
            ['SYSTEM', ['logs','Logs',matrix_log_state(),[]], ['doctor', 'Diagnostics'], ['help', 'Help'],
                ['profiles', 'Matrix Save Settings', '', []]]);
    }
    if ($branch eq 'appearance') {
        return ([undef,
            ['style', 'Style', $matrix_style, [qw(classic neon ice amber minimal)]],
            ['colours', 'Colours', $matrix_colour_mode, [qw(auto 16 256)]],
            ['clock', 'Clock', matrix_menu_bool('matrix_clock_seconds'), $toggle],
            ['cursor', 'Cursor', netbar_matrix_cursor_style(), [qw(block underscore)]]]);
    }
    if ($branch eq 'sidebar') {
        return ([undef,
            ['controls', 'Controls', matrix_controls_mode(), [qw(full off)]],
            ['accents', 'Accents', matrix_menu_bool('matrix_panel_accents'), $toggle],
            ['blink', 'Blink numbers', matrix_menu_bool('matrix_blink_numbers'), $toggle],
            ['order', 'Save order', matrix_menu_bool('matrix_order_autosave'), $toggle],
            ['confirm', 'Close guard', matrix_menu_bool('matrix_mouse_confirm_close'), $toggle]]);
    }
    if ($branch eq 'list_options') {
        my $sort = lc(Irssi::settings_get_str('matrix_nick_sort') // '') eq 'activity' ? 'activity' : 'rank';
        return ([undef,
            ['list_colours','Colours',matrix_list_mode(),[qw(follow default mixed ranks)]],
            ['list_ranks','Rank colours','',[]],
            ['sort','Nick order',$sort,[qw(rank activity)]]],
            ['WIDTH',
                ['list_auto','Auto width',matrix_menu_bool('matrix_list_auto_width'),$toggle],
                ['list_min',Irssi::settings_get_bool('matrix_list_auto_width') ? 'Minimum' : 'Fixed width',
                    Irssi::settings_get_int('nicklist_width'),[qw(8 10 11 12 14 16 18 20 24 28 32)]],
                ['list_max','Maximum',Irssi::settings_get_int('matrix_list_max_width'),[qw(11 14 16 18 20 24 28 32 40 48 64 80)]]]);
    }
    if ($branch eq 'list_ranks') {
        my $tones = [qw(red green yellow cyan blue pink white grey dim)];
        return ([undef, map {
            ['list_'.$_->[0], $_->[1], Irssi::settings_get_str('matrix_list_'.$_->[0]), $tones]
        } (['op','@ Operator'],['halfop','Halfop'],['voice','+ Voice'],['normal','Normal'])]);
    }
    if ($branch eq 'nicknames') {
        return ([undef,
            ['nickcolours', 'Nick colours', $matrix_nick_palette, \@matrix_nick_palettes],
            ['align', 'Nick align', matrix_nick_alignment_mode(), [qw(left right)]],
            ['whois', 'WHOIS', matrix_whois_output(), [qw(status active)]]]);
    }
    if ($branch eq 'cycle_options') {
        return ([undef,
            ['cycle_kick','Rejoin on kick',matrix_menu_bool('matrix_cycle_kick'),$toggle],
            ['cycle_alone','Alone, no op',matrix_menu_bool('matrix_cycle_alone'),$toggle],
            ['cycle_delay','Delay',Irssi::settings_get_int('matrix_cycle_delay'),[qw(2 3 5 10 15 30 60)]]]);
    }
    if ($branch eq 'away_options') {
        my $idle = int(Irssi::settings_get_time('network_statusbars_auto_away_idle') / 60000);
        my @minutes = (5,10,15,30,60,120,240,480);
        push @minutes, $idle if $idle > 0 && !grep { $_ == $idle } @minutes;
        return (
            ['AUTOMATIC',
                ['autoaway','Auto Away',matrix_menu_bool('network_statusbars_auto_away_enabled'),$toggle],
                ['awaydelay','Idle time',$idle,[sort { $a <=> $b } @minutes]],
                ['aw_reason','Away reason',length(Irssi::settings_get_str('matrix_away_reason')) ? 'custom':'default',[]]],
            ['NOTIFICATIONS',
                ['awnotice','Auto NOTICE',matrix_menu_bool('network_statusbars_away_notice_enabled'),$toggle],
                ['awpm','Reply to PM',matrix_menu_bool('matrix_away_pm_notice'),$toggle],
                ['aw_reply','NOTICE text',length(Irssi::settings_get_str('matrix_away_reply')) ? 'custom':'default',[]],
                ['awreason','Include reason',matrix_menu_bool('network_statusbars_away_notice_include_reason'),$toggle]],
            ['REPORT',
                ['awpmreport','Unread PMs',matrix_menu_bool('matrix_away_pm_report'),$toggle],
                ['awtext','Message text',matrix_menu_bool('network_statusbars_away_store_message_text'),$toggle]]);
    }
    if ($branch eq 'effects') {
        my $switch = Irssi::settings_get_bool('matrix_enabled') ? netbar_matrix_transition_mode() : 'off';
        return (
            ['ANIMATION',
                ['motion', 'Motion', matrix_menu_bool('matrix_motion_enabled'), $toggle],
                ['channel_fx', 'Channel FX', matrix_channel_effect(), []],
                ['privacy', 'Privacy FX', matrix_private_effect(), [qw(rain stars off)]]],
            ['WINDOWS',
                ['switch', 'Transitions', $switch, [qw(window join off)]],
                ['duration', 'Duration', matrix_menu_times('matrix_duration_ms', 180,250,360,500,700,900)]],
            ['KEYBOARD',
                ['input', 'Typing FX', matrix_menu_bool('matrix_input_enabled'), $toggle],
                ['flash', 'Flash time', matrix_menu_times('matrix_input_flash_ms', 20,35,50,80,100,120)]]);
    }
    if ($branch eq 'screen_settings' && length($ENV{STY} // '')) {
        my $list = matrix_menu_nicklist_mode();
        my @group = (undef);
        push @group, ['nicks', 'Nicklist', $list, [qw(screen off)]] unless $list eq 'fifo';
        push @group, ['screen', 'Transitions', matrix_menu_bool('matrix_screen_transition_enabled'), $toggle],
            ['keys', 'Typing FX', matrix_menu_bool('matrix_screen_input_enabled'), $toggle];
        return (\@group);
    }
    return ();
}

# Render just one branch. The current menu path is also the allowlist for
# clicks, so a stale row cannot apply an option from a different branch.
sub matrix_menu_branch {
    my ($branch) = @_;
    if ($branch eq 'channel_fx') {
        return ([undef,
            ['effect', 'Mode', matrix_channel_effect(), [qw(rain stars off)]],
            ['rain_options', 'Rain', '', []],
            ['star_options', 'Stars', '', []]]);
    }
    if ($branch eq 'rain_options') {
        return ([undef,
            ['rain_colour', 'Colour', $matrix_rain_colour, $matrix_star_choices{colour}],
            ['speed', 'Speed', matrix_menu_rain_speed(), [qw(slow normal fast)]],
            ['density', 'Density', matrix_menu_rain_density(), [qw(light normal heavy)]]]);
    }
    if ($branch eq 'star_options') {
        return ([undef, map {
            ['star_'.$_->[0], $_->[1], $matrix_star_settings{$_->[0]}, $_->[2]]
        } @matrix_star_options]);
    }
    return matrix_menu_sections($branch);
}

sub matrix_menu_group {
    my ($id) = @_;
    return $id =~ /\A(?:appearance|sidebar|nicknames|list_options|list_ranks|effects|away_options|cycle_options|screen_settings|channel_fx|rain_options|star_options)\z/;
}

sub matrix_menu_label {
    my ($id,$value) = @_;
    return $value eq 'on' ? 'HH:MM:SS' : 'HH:MM' if $id eq 'clock';
    return 'Follow chat' if $id eq 'list_colours' && $value eq 'follow' && $matrix_menu && $matrix_menu->{id} eq $id;
    return 'By rank' if $id eq 'list_colours' && $value eq 'ranks';
    return $value.' s' if $id eq 'cycle_delay';
    return $value.' min' if $id eq 'awaydelay';
    return $value . ' ms' if $id eq 'duration' || $id eq 'flash';
    return 'Active window' if $id eq 'whois' && $value eq 'active' && $matrix_menu && $matrix_menu->{id} eq 'whois';
    return ucfirst $value;
}

sub matrix_menu_row {
    my ($width, $label, $end, $hit, $colour, $suffix_colour) = @_;
    # All labels are local ASCII. Reserve the right edge before padding.
    $end //= '';
    my $room = $width - length($label) - length($end);
    $end = '' if $room < 1;
    $label = substr($label, 0, $width);
    my $pad = $width - length($label) - length($end);
    return {key=>'matrix_menu', mouse_kind=>$hit ? 'panel' : '', panel_hit=>$hit,
        text=>'%0' . $colour . $label . (' ' x $pad) . ($suffix_colour // '%K') . $end,
        plain_length=>$width};
}

# Use the same handler as /prvguard. The page and action keys come from
# this fixed list only. No IRC text or query references enter the menu.
sub matrix_guard_page {
    my ($page) = @_;
    my $enabled = matrix_menu_bool('prv_guard_enabled');
    my $mode = guard_ctcp_mode();
    if ($page eq 'main') {
        return ('Msg Guard',
            ['', 'ALL NETWORKS'],
            ['power', 'Protection', ucfirst $enabled],
            ['ctcp', $enabled eq 'on' ? 'CTCP mode' : 'CTCP paused', ucfirst $mode],
            ['status', 'Status', '>'],
            ['', 'ACTIONS'],
            ['unlock', 'Unlock', '>'],
            ['purge', 'Purge PMs', '>']);
    }
    if ($page eq 'status') {
        my ($pm, $ctcp) = guard_menu_locks();
        my $rate = sub {
            my $key = 'prv_guard_' . $_[0];
            my $count = Irssi::settings_get_int($key . '_limit');
            return 'Off' if $count <= 0;
            my $seconds = guard_setting_seconds($key . '_window') || $_[1];
            return "$count/$seconds" . 's';
        };
        my $max = Irssi::settings_get_int('prv_guard_max_queries');
        return ('Status',
            ['', 'Protection', ucfirst $enabled],
            ['', 'PM / NOTICE'],
            ['', 'New senders', $rate->('mass', 1)],
            ['', 'Per sender', $rate->('sender', 3)],
            ['', 'Mass block', (guard_setting_seconds('prv_guard_mass_block_time') || 60) . 's'],
            ['', 'Max PMs', $max > 0 ? $max : 'Off'],
            ['', 'Flood cleanup', ucfirst matrix_menu_bool('prv_guard_auto_close_flood_queries')],
            ['', 'CTCP'],
            ['', $enabled eq 'on' ? 'Mode' : 'Paused', ucfirst $mode],
            ['', 'Senders', $rate->('ctcp_mass', 1)],
            ['', 'Per sender', $rate->('ctcp_sender', 10)],
            ['', 'Mass block', (guard_setting_seconds('prv_guard_ctcp_mass_block_time') || 60) . 's'],
            ['', 'PING/VER', ucfirst matrix_menu_bool('prv_guard_ctcp_allow_ping_version')],
            ['', 'NETWORK LOCKS'], ['', 'PM', $pm], ['', 'CTCP', $ctcp],
            ['cancel', '< Back']);
    }
    if ($page eq 'power' || $page eq 'ctcp') {
        my $ctcp = $page eq 'ctcp';
        my @values = $ctcp ? qw(strict limit block off) : qw(on off);
        my $current = $ctcp ? $mode : $enabled;
        my @rows = map {
            my $key = $ctcp ? "ctcp $_" : $_;
            my $active = $_ eq $current;
            [$key, ($active ? '[x] ' : '[ ] ') . ucfirst($_), '', $active ? '%G' : '%W']
        } @values;
        return ($ctcp ? 'CTCP mode' : 'Protection', @rows);
    }
    my %confirm = (
        off    => ['Protection', 'Resets all blocks', 'Disable guard'],
        unlock => ['Unlock', 'Reset all counters', 'Clear all blocks'],
        purge  => ['Purge PMs', 'All open PMs', 'Close all PMs'],
    );
    if ($page =~ /\Actcp (strict|limit|block|off)\z/) {
        $confirm{$page} = ['CTCP mode', 'Reset CTCP blocks', 'Set CTCP ' . ucfirst($1)];
    }
    my $prompt = $confirm{$page} or return;
    return ($prompt->[0], ['', 'ALL NETWORKS'], ['', $prompt->[1], '', '%w'],
        ['cancel', 'Cancel', '', '%G'], ['apply', $prompt->[2], '', '%R']);
}

sub matrix_guard_click {
    my ($hit) = @_;
    my $page = $matrix_menu->{tool_page} // 'main';
    return unless $page eq ($hit->{item_id} // '');
    my $key = $hit->{action} // '';
    my ($title, @rows) = matrix_guard_page($page);
    return unless length($key) && grep { $_->[0] eq $key } @rows;
    return matrix_menu_back() if $key eq 'cancel';

    # Choosing the already active mode must not clear live counters.
    if (($page eq 'power' && $key eq matrix_menu_bool('prv_guard_enabled'))
        || ($page eq 'ctcp' && $key eq 'ctcp ' . guard_ctcp_mode())) {
        return matrix_menu_close();
    }
    if ($key ne 'on' && $key ne 'apply') {
        $matrix_menu = {id=>'guard', tool_page=>$key, page=>0, previous=>$matrix_menu};
        return netbar_refresh_all();
    }
    # Only the confirmation pages above expose 'apply'.
    my $request = $key eq 'apply' ? $page : $key;
    matrix_menu_close();
    guard_cmd_prvguard($request);
}

# Fixed page actions and validated names. The file is read when entering
# the menu, not during redraws, typing or visual effects.
# The name editor owns only its own buffer. Native drafts, cursor position
# and keyboard bindings remain intact. Accept names only while this page
# is visible. A name is never evaluated as an Irssi command.
# Edit locally in the native UTF-8 input line. Capture both signal paths
# before aliases, restore the previous draft and never submit it to IRC.
sub matrix_away_typing {
    return $matrix_menu && !$matrix_privacy && !$matrix_unloading
        && ($matrix_menu->{id} eq 'aw_reason' || $matrix_menu->{id} eq 'aw_reply');
}
sub matrix_away_editor_save {
    my ($value)=@_;
    return unless matrix_away_typing();
    my $kind=substr($matrix_menu->{id},3);
    return matrix_menu_back() if ($matrix_menu->{owner}//'') ne matrix_visual_window_key(Irssi::active_win());
    if (!matrix_away_write($kind,$value)) {
        $matrix_menu->{entry_error}='Max 220 UTF-8 bytes';
        return netbar_schedule_refresh();
    }
    matrix_menu_back();
}
sub matrix_away_editor_submit {
    return unless matrix_away_typing();
    delete $matrix_menu->{submit};
    matrix_away_editor_save(delete $matrix_menu->{pending_text});
}
sub matrix_away_editor_line {
    my ($line)=@_;
    Irssi::signal_stop();
    if (($line//'') =~ m{^\s*/}) {
        $matrix_menu->{entry_error}='Text only';
        return netbar_schedule_refresh();
    }
    my $tag=delete $matrix_menu->{submit};
    if (defined $tag || ($line//'') =~ /[\x00-\x1f\x7f]/) {
        Irssi::timeout_remove($tag) if defined $tag;
        delete $matrix_menu->{pending_text};
        $matrix_menu->{entry_error}='One line only';
        return netbar_schedule_refresh();
    }
    $matrix_menu->{pending_text}=$line;
    $matrix_menu->{submit}=Irssi::timeout_add_once(180,'matrix_away_editor_submit',0);
}
sub matrix_profile_typing {
    return $matrix_menu && !$matrix_privacy && !$matrix_unloading
        && $matrix_menu->{id} eq 'profiles' && ($matrix_menu->{tool_page}//'') eq 'new';
}
# Irssi may deliver a paste as one line instead of individual key events.
# Keep the draft out of that line. Restore it only to the same window.
sub matrix_name_begin {
    $matrix_menu->{owner} = matrix_visual_window_key(Irssi::active_win());
    $matrix_menu->{draft} = Irssi::parse_special('$L') // '';
    $matrix_menu->{position} = Irssi::gui_input_get_pos();
    Irssi::gui_input_set('');
}
sub matrix_name_end {
    return unless $matrix_menu && exists $matrix_menu->{owner};
    my $owner = delete $matrix_menu->{owner};
    Irssi::timeout_remove(delete $matrix_menu->{submit}) if defined $matrix_menu->{submit};
    return unless $owner eq matrix_visual_window_key(Irssi::active_win());
    Irssi::gui_input_set($matrix_menu->{draft});
    Irssi::gui_input_set_pos($matrix_menu->{position}) if defined $matrix_menu->{position};
}
sub matrix_name_insert {
    my ($line) = @_;
    my $name = ($matrix_menu->{entry} // '') . lc($line // '');
    if (matrix_profile_name($name)) {
        $matrix_menu->{entry}=$name;
        $matrix_menu->{entry_error}='';
    } else {
        $matrix_menu->{entry_error}='Use a-z 0-9 _ -';
    }
    netbar_schedule_refresh();
}
sub matrix_name_pending {
    my $typed = Irssi::parse_special('$L') // '';
    return unless length $typed;
    Irssi::gui_input_set('');
    matrix_name_insert($typed);
}
sub matrix_name_submit {
    return unless matrix_profile_typing();
    delete $matrix_menu->{submit};
    matrix_profile_create();
}
sub matrix_name_line {
    my ($line) = @_;
    Irssi::signal_stop();
    if (defined $matrix_menu->{submit}) {
        Irssi::timeout_remove(delete $matrix_menu->{submit});
        $matrix_menu->{entry_error}='One name at a time';
        return netbar_schedule_refresh();
    }
    matrix_name_insert($line);
    $matrix_menu->{submit} = Irssi::timeout_add_once(140,'matrix_name_submit',0);
}

sub matrix_profile_create {
    return unless matrix_profile_typing();
    matrix_name_pending();
    my $name = $matrix_menu->{entry} // '';
    return if $matrix_menu->{entry_error};
    if (!matrix_profile_name($name) || grep { $_ eq $name } @{$matrix_menu->{profile_names}}) {
        $matrix_menu->{entry_error} = length($name) ? 'Name already used' : 'Enter a name';
        return netbar_refresh_all();
    }
    matrix_menu_close();
    matrix_profile_run('save',$name,1);
}
sub matrix_profile_name_key {
    my ($code) = @_;
    return 0 unless defined $code;
    # Let the built-in CSI mouse bindings consume the introducer. Their
    # existing capture hooks own the coordinates and button payload.
    if ($code==27) { $matrix_menu->{esc}=1; return 0; }
    my $esc = delete $matrix_menu->{esc};
    if ($esc) {
        $matrix_menu->{esc}=2 if $esc==1 && ($code==91 || $code==79);
        return 0;
    }
    Irssi::signal_stop();
    matrix_name_pending();
    if ($code==13 || $code==10) {
        matrix_profile_create();
        return 1;
    }
    if ($code==3 || $code==7) {
        matrix_menu_back();
        return 1;
    }
    my $name = $matrix_menu->{entry} // '';
    my $error = '';
    if ($code==8 || $code==127) { chop $name; }
    elsif ($code==21) { $name=''; }
    elsif ($code>=32 && $code<127 && matrix_profile_name($name.lc(chr($code)))) {
        $name .= lc chr($code);
    } else {
        $error = length($name)>=16 ? 'Max 16 characters' : 'Use a-z 0-9 _ -';
    }
    $matrix_menu->{entry}=$name;
    $matrix_menu->{entry_error}=$error;
    netbar_schedule_refresh();
    return 1;
}

sub matrix_profile_page {
    my ($page,$names) = @_;
    my %saved = map { $_=>1 } @$names;
    if ($page eq 'main') {
        my $label = matrix_profile_label();
        return ('Matrix profiles',
            ['', 'ACTIVE PROFILE'], ['', $label, '', matrix_profile_selected($label) ? '%G' : '%W'],
            ['auto','Auto Save',matrix_auto_on() ? 'On' : 'Off'],
            ['save','Save profiles','>'], ['load','Load profiles','>'],
            ['delete','Delete profiles','>'], ['reset','Factory reset','>']);
    }
    if ($page eq 'new') {
        my $name = $matrix_menu->{entry} // '';
        my $error = $matrix_menu->{entry_error} // '';
        return ('New name', ['', 'Type profile name'],
            ['', $name.'_','','%W'], ['', $error || '1-16  a-z 0-9 _ -','',$error ? '%R' : '%w'],
            ['create','Save','','%G'], ['cancel','Cancel']);
    }
    my %titles = (save=>'Save profiles',load=>'Load profiles',delete=>'Delete profiles');
    if (exists $titles{$page}) {
        my $save = $page eq 'save';
        my @list = @$names;
        if ($save) {
            @list = ('default');
            my $active = matrix_profile_label();
            unshift @list, $active if $saved{$active} && $active ne 'default';
        }
        my @rows = map {
            my $active = matrix_profile_selected($_);
            $page eq 'delete' && $_ eq 'default'
                ? ['', 'default', 'locked', $active ? '%G' : '%w']
                : ["$page $_", $_, $active ? '*' : $save && !$saved{$_} ? '+' : '', $active ? '%G' : '%W']
        } @list;
        push @rows, ['new','New name...','>'] if $save && matrix_custom_count(\%saved)<64;
        push @rows, ['cancel','No profiles yet'] unless @rows;
        return ($titles{$page}, @rows);
    }
    if ($page =~ /\Adelete (.+)\z/ && $1 ne 'default' && $saved{$1}) {
        my $name = $1;
        my $startup = $matrix_menu->{profile_state}{startup} eq $name;
        return ('Delete profile?', ['', $name, '', matrix_profile_selected($name) ? '%G' : '%W'],
            ['', 'Cannot be undone', '', '%w'],
            ['', matrix_profile_selected($name) ? ($saved{default} ? 'Load default' : 'Create default')
                : $startup ? 'Default on start' : 'Only this profile', '', '%w'],
            ['cancel','Cancel','','%G'], ['confirm_delete','Yes, delete','','%R']);
    }
    return ('Factory reset', ['', 'Auto Save off'], ['', 'Keep others'],
        ['cancel','Cancel','','%G'], ['apply','Reset default','','%R']) if $page eq 'reset';
    return ('Profiles', ['cancel','< Back']);
}

sub matrix_profile_click {
    my ($hit) = @_;
    my $page = $matrix_menu->{tool_page} // 'main';
    return unless $page eq ($hit->{item_id} // '');
    my $names = $matrix_menu->{profile_names};
    my ($title,@rows) = matrix_profile_page($page,$names);
    my $key = $hit->{action} // '';
    return unless length($key) && grep { $_->[0] eq $key } @rows;
    return matrix_menu_back() if $key eq 'cancel';
    if ($key eq 'auto') {
        return unless matrix_auto_commit(!matrix_auto_on());
        my $revision;
        my $db = eval { matrix_profile_read(\$revision) };
        if ($@) { my $error=$@; matrix_menu_close(); return matrix_profile_error($error); }
        $matrix_menu->{profile_state} = {startup=>$db->{active},revision=>$revision};
        $matrix_menu->{profile_names} = [sort keys %{$db->{profiles}}];
        return netbar_refresh_all();
    }
    return matrix_profile_create() if $key eq 'create';
    if ($key =~ /\A(save|load) (.+)\z/) {
        my ($op,$name) = ($1,$2);
        my $new_slot = $op eq 'save' && !grep { $_ eq $name } @$names;
        my $revision = $matrix_menu->{profile_state}{revision} // '';
        matrix_menu_close();
        return matrix_profile_run($op,$name,$new_slot,$revision);
    }
    if ($key eq 'confirm_delete') {
        return unless $page =~ /\Adelete (.+)\z/;
        my $name = $1;
        return if time() < ($matrix_menu->{confirm_after} // 0);
        my $revision = $matrix_menu->{profile_state}{revision};
        matrix_menu_close();
        return matrix_profile_edit('delete',$name,undef,$revision);
    }
    if ($key eq 'apply' && $page eq 'reset') {
        my $revision = $matrix_menu->{profile_state}{revision} // '';
        matrix_menu_close();
        return matrix_profile_run('reset','',0,$revision);
    }
    $matrix_menu = {id=>'profiles',tool_page=>$key,profile_names=>$names,
        profile_state=>$matrix_menu->{profile_state},page=>0,previous=>$matrix_menu};
    matrix_name_begin() if $key eq 'new';
    $matrix_menu->{confirm_after} = time()+0.38 if $key =~ /\Adelete /;
    netbar_refresh_all();
}

sub matrix_menu_rows {
    my ($width, $height) = @_;
    return () if $height < 1;
    my $id = $matrix_menu->{id};
    my $parent = $matrix_menu->{previous} ? $matrix_menu->{previous}{id} : 'home';
    # Both multi-page tools use one root entry, with their own action lists.
    my $tool = $id eq 'guard' || $id eq 'profiles' || $id eq 'logs';
    my @sections = matrix_menu_branch($tool ? 'home' : $parent);
    my %index = map { $_->[0] => $_ } map { @$_[1..$#$_] } @sections;
    my $item = $index{$id};
    $id = $matrix_menu->{id} = 'home' unless $item && $item->[3];
    my $home = $id eq 'home';
    my $hit = sub { return {type=>'MATRIX_MENU', name=>$_[0], action=>$_[1] // '', direction=>$id} };
    my $tool_page = $matrix_menu->{tool_page} // 'main';
    my ($title, @tool_rows) = $id eq 'profiles'
        ? matrix_profile_page($tool_page,$matrix_menu->{profile_names})
        : $id eq 'logs' ? matrix_log_page($tool_page,$width) : $id eq 'guard' ? matrix_guard_page($tool_page) : ();
    my @rows = (matrix_menu_row($width, $home ? ' MATRIX MENU' : ' < ' . ($title // $item->[1]),
        $home ? '[x] ' : 'Back ', $hit->('back'), '%G', '%w'));
    return @rows if $height == 1;
    my @groups;
    if ($home || matrix_menu_group($id)) {
        @sections = matrix_menu_branch($id) unless $home;
        for my $group (@sections) {
            my @lines;
            for my $i (1..$#$group) {
                my ($key, $label, $value, $options) = @{$group->[$i]};
                my $text = defined($value) && length($value) ? matrix_menu_label($key,$value) : '';
                my $narrow = $width < 26;
                my $prefix = $narrow ? ' ' : '   ';
                # In a narrow panel reserve the same final column for all
                # values, even if the style, alignment or clock changes.
                if ($narrow) {
                    my %short = (profiles=>'Matrix profiles', density=>'Density', switch=>'Switch', blink=>'Blink',
                        sort=>'Nick sort', nickcolours=>'Nick hues', star_speed=>'Twinkle', star_density=>'Star count', confirm=>'Confirm');
                    $label = $short{$key} // $label;
                }
                my $end = length($text) ? $text . ($narrow ? '' : '  > ') : '> ';
                push @lines, matrix_menu_row($width, $prefix.$label, $end,
                    $hit->('open',$key), '%W', $options ? '%w' : '%G');
            }
            push @groups, [$group->[0], @lines];
        }
    }
    elsif ($id eq 'close_read' || $id eq 'close_all') {
        my $read = $id eq 'close_read';
        push @groups, [undef,
            matrix_menu_row($width, ' ALL NETWORKS', '', undef, '%w'),
            matrix_menu_row($width, $read ? ' Keep unread PMs' : ' Includes unread', '', undef, '%W'),
            matrix_menu_row($width, ' Cancel', '', $hit->('choose','cancel'), '%G'),
            matrix_menu_row($width, ' '.$item->[1], '', $hit->('choose','close'), $read ? '%W' : '%R')];
    }
    elsif (matrix_away_typing()) {
        my $message=$matrix_menu->{entry_error} || 'Edit input below';
        push @groups,[undef,
            matrix_menu_row($width,' '.$message,'',undef,$matrix_menu->{entry_error}?'%R':'%w'),
            matrix_menu_row($width,' Save','Enter ',$hit->('awedit','save'),'%G'),
            matrix_menu_row($width,' Use default','',$hit->('awedit','default'),'%W'),
            matrix_menu_row($width,' Cancel','',$hit->('back'),'%w')];
    }
    elsif ($tool) {
        # The complete name and both choices must fit together on screen.
        if ($id eq 'profiles' && $tool_page =~ /\A(?:delete |new$)/ && ($height < 6 || $width < 19)) {
            @tool_rows = (['cancel','Resize or go back','','%G']);
        }
        if ($id eq 'logs' && $tool_page =~ /\Aconfirm / && ($height<5 || $width<19)) {
            @tool_rows=(['cancel','Resize or go back','','%G']);
        }
        my @lines;
        for my $row (@tool_rows) {
            my ($key, $label, $end, $colour) = @$row;
            my $target = $key ? { %{$hit->($id,$key)}, item_id=>$tool_page } : undef;
            my $indent = $key && $width >= 26 ? '   ' : ' ';
            my $suffix = defined($end) && length($end) ? $end . ($width >= 26 ? ' ' : '') : '';
            if ($tool_page eq 'status' && length($indent.$label.$suffix) >= $width) {
                push @lines, matrix_menu_row($width, $indent.$label, '', undef, '%W');
                ($indent, $label) = ('', '');
            }
            push @lines, matrix_menu_row($width, $indent.$label, $suffix, $target,
                $colour // ($key || length($suffix) ? '%W' : '%G'),
                $end && ($end eq '>' || ($id eq 'profiles' && $end eq '*')) ? '%G' : '%w');
            $lines[-1]{fixed_green} = 1 if $id eq 'profiles' && matrix_profile_selected($label);
        }
        push @groups, [undef, @lines];
    }
    else {
        my @choices;
        for my $choice (@{$item->[3]}) {
            my $active = $choice eq $item->[2];
            my $text = ($active ? ' [x] ' : ' [ ] ') . matrix_menu_label($id,$choice);
            my $colour = $active ? '%G' : '%W';
            if ($id eq 'star_colour' || $id eq 'rain_colour') {
                my $tint = $matrix_effect_tints{$choice} // $matrix_styles{$matrix_style};
                $colour = $matrix_has_palette ? matrix_colour_code($tint->[3][1])
                    : ($tint->[5] // matrix_nick_swatch($choice));
            }
            push @choices, matrix_menu_row($width, $text, '', $hit->('choose',$choice), $colour);
        }
        push @groups, [undef, @choices];
    }

    # Keep headings with their items. Short terminals have their own pages,
    # independent of the normal channel scroll position and PM pagination.
    my $count = 0;
    $count += @$_ - (defined($_->[0]) ? 0 : 1) for @groups;
    my $limit = $height - 1;
    my $spaced = @groups > 1 && $count + @groups - 1 <= $limit;
    my $paged = $count > $limit && $limit >= 2;
    $limit-- if $paged;
    my @pages = ([]);
    for my $group (@groups) {
        push @{$pages[-1]}, matrix_menu_row($width,'','',undef,'%K')
            if $spaced && @{$pages[-1]};
        my ($heading,@items) = @$group;
        $heading = undef if $limit < 2;
        my $head = defined($heading) ? 1 : 0;
        while (@items) {
            my $page = $pages[-1];
            my $space = $limit - @$page;
            if ($space <= $head || (@$page && $head + @items <= $limit && $head + @items > $space)) {
                push @pages, [];
                next;
            }
            push @$page, matrix_menu_row($width, ' '.$heading, '', undef, '%G') if $head;
            push @$page, splice(@items,0,$space-$head);
        }
    }
    my $page = $matrix_menu->{page} // 0;
    $page = $#pages if $page > $#pages;
    $matrix_menu->{page} = $page;
    $matrix_menu->{pages} = scalar @pages;
    push @rows, @{$pages[$page]};
    if ($paged && @pages > 1) {
        push @rows, matrix_menu_row($width,'','',undef,'%w') while @rows < $height-1;
        my $pager = matrix_menu_row($width, ' < Prev ' . ($page+1) . '/' . scalar(@pages),
            'Next > ', undef, '%w','%G');
        $pager->{mouse_kind} = 'menu_page';
        $pager->{page} = "$id:$page";
        push @rows, $pager;
    }
    return @rows;
}

sub matrix_menu_change_page {
    my ($delta) = @_;
    return unless $matrix_menu && ($matrix_menu->{pages} // 0) > 1;
    my $pages = $matrix_menu->{pages};
    $matrix_menu->{page} = ($matrix_menu->{page}+$delta+$pages) % $pages;
    netbar_refresh_all();
}

sub matrix_menu_open {
    return if $matrix_privacy || $matrix_unloading;
    return netbar_navigation_notice('MATRIX: The menu needs the left panel.') unless netbar_sidebar_window();
    $matrix_inbox = '';
    $matrix_inbox_page = 0;
    undef $matrix_nick_menu;
    matrix_name_end();
    $matrix_menu = {id=>'home', page=>0};
    netbar_refresh_all();
}

sub matrix_menu_close {
    matrix_name_end();
    undef $matrix_menu;
    netbar_refresh_all();
}

sub matrix_menu_back {
    return unless $matrix_menu;
    matrix_name_end();
    return matrix_menu_close() if $matrix_menu->{id} eq 'home';
    $matrix_menu = $matrix_menu->{previous} // {id=>'home', page=>$matrix_menu->{parent} // 0};
    netbar_refresh_all();
}

sub matrix_menu_click {
    my ($hit) = @_;
    return if $matrix_privacy || $matrix_unloading;
    my ($op,$value) = @$hit{qw(name action)};
    if ($op eq 'toggle') {
        return if $matrix_menu || $matrix_nick_menu || $matrix_inbox;
        return matrix_menu_open();
    }
    return unless $matrix_menu;
    return matrix_menu_back() if $op eq 'back';
    return matrix_menu_change_page($value) if $op eq 'page';
    return unless $matrix_menu->{id} eq $hit->{direction};
    if ($op eq 'awedit' && matrix_away_typing()) {
        return matrix_away_editor_save('') if $value eq 'default';
        return matrix_away_editor_save(Irssi::parse_special('$L') // '') if $value eq 'save';
        return;
    }
    return matrix_profile_click($hit) if $op eq 'profiles' && $matrix_menu->{id} eq 'profiles';
    if ($op eq 'logs' && $matrix_menu->{id} eq 'logs') {
        matrix_log_click($hit);
        # A synchronous write or redraw can take longer than the click guard.
        $matrix_menu_last_click->[3] = time() + 0.38 if $matrix_menu_last_click;
        return;
    }
    return matrix_guard_click($hit) if $op eq 'guard' && $matrix_menu->{id} eq 'guard';
    my $page_id = $matrix_menu->{id};
    my $at_group = matrix_menu_group($page_id);
    return if $op eq 'open' && $page_id ne 'home' && !$at_group;
    my $id = $op eq 'open' ? $value : $page_id;
    my $parent = $matrix_menu->{previous} ? $matrix_menu->{previous}{id} : 'home';
    my $branch = $op eq 'open' ? $page_id : $parent;
    # Validate the selected entry against the current menu, including
    # context-specific choices, before applying a setting.
    my ($item) = grep { $_->[0] eq $id }
        map { @$_[1..$#$_] } matrix_menu_branch($branch);
    return unless $item;
    if ($op eq 'open' && $item->[3]) {
        my $next = {id=>$id, page=>0, previous=>$matrix_menu};
        if ($id eq 'profiles') {
            # Only flush actual pending edits when opening the profile menu.
            return unless matrix_auto_flush_pending();
            my $revision;
            my $db = eval { matrix_profile_read(\$revision) };
            return matrix_profile_error($@) if $@;
            $next->{profile_names} = [sort keys %{$db->{profiles}}];
            $next->{profile_state} = {startup=>$db->{active},revision=>$revision};
        }
        $matrix_menu = $next;
        if (matrix_away_typing()) {
            matrix_name_begin();
            my $text=Irssi::settings_get_str('matrix_away_'.substr($id,3)) // '';
            Irssi::gui_input_set($text);
            Irssi::gui_input_set_pos(length matrix_decode_valid_utf8($text));
        }
        return netbar_refresh_all();
    }
    if ($item->[3]) {
        return unless $op eq 'choose' && grep { $_ eq $value } @{$item->[3]};
        return matrix_menu_back() if $value eq 'cancel';
        if ($id eq 'close_read' || $id eq 'close_all') {
            return unless $value eq 'close';
            matrix_menu_close();
            return guard_start_purge($id eq 'close_read' ? 'read' : 'all');
        }
    }
    # Return to the group for further edits. Commands close the menu.
    $matrix_menu = matrix_menu_group($parent) ? $matrix_menu->{previous} : undef;
    if (!$item->[3]) {
        netbar_refresh_all();
        return netbar_command_inbox('') if $id eq 'inbox';
        return matrix_doctor() if $id eq 'doctor';
        return matrix_print_help() if $id eq 'help';
        return;
    }
    # Reuse the live command handlers, suppressing routine status echoes.
    # No command is pasted into the input or sent to a network.
    local $matrix_menu_applying = 1;
    my %prefix = (controls=>'controls ',style=>'style ',cursor=>'cursor ',
        effect=>'effect ', privacy=>'privacy effect ', rain_colour=>'rain colour ', speed=>'rain speed ', density=>'rain ',
        switch=>'',duration=>'duration ',input=>'input ',flash=>'input duration ',
        motion=>'motion ',screen=>'screen ',keys=>'screen input ');
    my %flags = (clock=>'matrix_clock_seconds',blink=>'matrix_blink_numbers',
        accents=>'matrix_panel_accents',order=>'matrix_order_autosave',confirm=>'matrix_mouse_confirm_close');
    @flags{qw(awpm awpmreport)} = qw(matrix_away_pm_notice matrix_away_pm_report);
    @flags{qw(awnotice awreason awtext)} = qw(network_statusbars_away_notice_enabled network_statusbars_away_notice_include_reason network_statusbars_away_store_message_text);
    if ($id eq 'autoaway' || $id eq 'awaydelay') {
        netbar_command_autoaway($id eq 'autoaway' ? $value : 'duration '.$value.'min');
    }
    elsif (exists $prefix{$id}) { netbar_command_matrix($prefix{$id} . $value); }
    elsif (exists $flags{$id}) {
        matrix_setting_bool($flags{$id}, $value eq 'on' ? 1 : 0);
        Irssi::statusbar_items_redraw('matrix_sidebar_clock') if $id eq 'clock';
    }
    elsif ($id =~ /\Astar_([a-z]+)\z/) { matrix_command_stars("$1 $value"); }
    elsif ($id eq 'cycle_delay') {
        matrix_setting_int('matrix_cycle_delay',int($value));
        matrix_cycle_settings();
    }
    elsif ($id eq 'cycle_kick' || $id eq 'cycle_alone') {
        matrix_setting_bool('matrix_'.$id,$value eq 'on' ? 1 : 0);
        matrix_cycle_settings();
    }
    elsif ($id eq 'whois') { matrix_command_whois($value); }
    elsif ($id eq 'colours') { matrix_command_palette($value); }
    elsif ($id eq 'nickcolours') { matrix_command_nick_colours($value); }
    elsif ($id eq 'align') { matrix_command_nickalign($value); }
    elsif ($id =~ /\Alist_(auto|min|max)\z/) {
        my $selected = $1;
        if ($selected eq 'auto') {
            matrix_setting_bool('matrix_list_auto_width',$value eq 'on' ? 1 : 0);
        } elsif ($selected eq 'min') {
            matrix_setting_int('nicklist_width',int($value));
            matrix_setting_int('matrix_list_max_width',int($value)) if $value > Irssi::settings_get_int('matrix_list_max_width');
        } else {
            matrix_setting_int('matrix_list_max_width',int($value));
            matrix_setting_int('nicklist_width',int($value)) if $value < Irssi::settings_get_int('nicklist_width');
        }
        nicklist_read_settings();
        nicklist_make();
    }
    elsif ($id =~ /\Alist_(?:colours|op|halfop|voice|normal)\z/) {
        matrix_setting_str('matrix_'.$id, $value);
        matrix_setting_str('matrix_list_colours','ranks') unless $id eq 'list_colours';
        nicklist_make();
    }
    elsif ($id eq 'sort') { nicklist_command_sort($value); }
    elsif ($id eq 'nicks') {
        $value eq 'screen' ? nicklist_command_screen() : nicklist_command_off();
    }
    matrix_auto_commit();
    netbar_refresh_all();
}


sub matrix_inbox_rows {
    my ($width, $height) = @_;
    my @entries = matrix_inbox_entries($matrix_inbox);
    my $num = scalar @entries;
    my $slots = int(($height - 2) / 3);
    $slots = 1 if $slots < 1;
    my $last = $num ? int(($num - 1) / $slots) : 0;
    $matrix_inbox_page = $last if $matrix_inbox_page > $last;
    $matrix_inbox_page = 0 if $matrix_inbox_page < 0;
    my $start = $matrix_inbox_page * $slots;
    my $title = $matrix_inbox eq 'all' ? 'UNREAD' : 'INBOX';
    my @rows = (matrix_panel_line($width, " $title ($num)   [x]", '%G', {type=>'INBOX', name=>'off'}));
    if (!$num) {
        push @rows, matrix_panel_line($width, ' All caught up', '%w');
    }
    for my $i ($start .. $start + $slots - 1) {
        my $e = $entries[$i] or last;
        my $time = strftime('%H:%M', localtime($e->{stamp}));
        my $net = netbar_network_name_for_server($e->{item}->{server});
        my $hit = { type=>'INBOX', name=>'open', connection=>$e->{id} };
        push @rows, matrix_panel_line($width, " $time $net $e->{kind} ($e->{count})", '%G', $hit),
            matrix_panel_line($width, " $e->{number}/$e->{name}", '%W', $hit),
            matrix_panel_line($width, ' ' . (length($e->{preview} // '') ? $e->{preview} : '...'), '%w', $hit);
    }
    if ($last) {
        my $page = ($matrix_inbox_page + 1) . '/' . ($last + 1);
        push @rows, matrix_panel_line($width, " Page $page  [>]", '%G', {type=>'INBOX', name=>'more'});
    }
    splice @rows, $height if @rows > $height;
    return @rows;
}

sub matrix_inbox_close {
    $matrix_inbox = '';
    $matrix_inbox_page = 0;
    netbar_sidebar_follow_active();
    netbar_schedule_refresh();
}

sub matrix_inbox_open {
    my ($which, $id) = @_;
    my @entries = matrix_inbox_entries($matrix_inbox || 'all');
    my @matches = grep { $id ? $_->{id} eq $id : $which eq 'next'
        ? !netbar_focus_matches($_->{id}) : $_->{number} == $which } @entries;
    return netbar_schedule_refresh() if $id && !@matches;
    return netbar_navigation_notice('MATRIX: No other matching unread conversation.') unless @matches;
    return netbar_navigation_notice('MATRIX: Shared window. Click the conversation in /inbox.')
        if !$id && $which ne 'next' && @matches > 1;
    my $e = $matches[0];
    my $item = $e->{item};
    my $net = netbar_network_name_for_server($item->{server});
    delete $collapsed_networks{lc $net};
    matrix_inbox_close();
    if ($e->{kind} eq 'PM') {
        # Scroll before activating so an off-screen first PM remains unread
        # while the user is reading history, as in the regular channel view.
        my $view = eval { $item->window()->view() };
        my $line = eval { $view->get_bookmark('matrix_pm_' . $item->{_irssi}) } if $view;
        eval { $view->scroll_line($line->next() || $line) } if $line;
        matrix_sidebar_pm_reveal_query_entry({query=>$item,tag=>$item->{server}->{tag},nick=>$item->{name}});
    }
    netbar_focus_item($item);
}

sub netbar_command_inbox {
    return if $matrix_privacy;
    matrix_name_end();
    undef $matrix_menu;
    undef $matrix_nick_menu;
    my $arg = lc($_[0] // '');
    $arg =~ s/^\s+|\s+$//g;
    return matrix_inbox_close() if $arg eq 'off' || $arg eq 'close';
    return matrix_inbox_open($arg) if $arg eq 'next' || $arg =~ /^\d{1,8}$/;
    if ($arg eq 'more' || $arg eq 'prev') {
        my $panel = netbar_sidebar_window();
        return unless $matrix_inbox && $panel;
        my $slots = int((matrix_panel_capacity($panel->{height}) - 2) / 3);
        my @e = matrix_inbox_entries($matrix_inbox);
        my $n = @e ? int($#e / ($slots > 0 ? $slots : 1)) + 1 : 1;
        $matrix_inbox_page = ($matrix_inbox_page + ($arg eq 'more' ? 1 : -1) + $n) % $n;
    }
    elsif ($arg eq '' || $arg eq 'all') {
        return netbar_navigation_notice('MATRIX: Expand the terminal or enable /netbars. Use /matrix next to jump.')
            unless netbar_sidebar_window();
        $matrix_inbox = $arg || 'alerts';
        $matrix_inbox_page = 0;
    }
    else { return netbar_navigation_notice('MATRIX: /inbox [all|next|number|more|prev|off]'); }
    netbar_schedule_refresh();
}

# Hide the view, never edit or discard the text buffer. Keep native levels
# separate for each view. Bookmarks outlive an ordinary refresh but no line
# pointer is kept across callbacks, even when history is pruned or cleared.
sub matrix_privacy_mask {
    my ($w) = @_;
    return unless $matrix_privacy && $w && !netbar_sidebar_is_window($w);
    my $view = eval { $w->view() };
    return unless $view && $view->{_irssi} && defined($view->{hidden_level});
    my $key = matrix_visual_window_key($w);
    my $old = $matrix_private_views{$key};
    return if $old && $old->{view} eq $view->{_irssi} && $view->{hidden_level} == -1;
    my $state = {view=>$view->{_irssi}, level=>$view->{hidden_level}};
    if (!$view->{bottom} && $view->{startline}) {
        $state->{history} = eval { $view->set_bookmark('matrix_private_top',$view->{startline}); 1 };
    }
    $matrix_private_views{$key} = $state;
    $view->set_hidden_level(-1);
    $view->redraw();
}

# Restoring a native hidden_level can reformat the whole scrollback.
# Unmask the focused window and controls first. Reacquire background views
# by identity, not by refnum, in small batches between frames.
sub matrix_restore_one {
    my ($w) = @_;
    my $state = delete $matrix_private_views{matrix_visual_window_key($w)} or return;
    my $view = eval { $w->view() };
    return unless $view && ($view->{_irssi} // '') eq $state->{view}
        && $view->{hidden_level} == -1;
    $view->set_hidden_level($state->{level});
    if ($state->{history}) {
        my $line = eval { $view->get_bookmark('matrix_private_top') };
        eval { $view->scroll_line($line) } if $line;
    }
    $view->redraw();
}

sub matrix_restore_cancel {
    Irssi::timeout_remove($matrix_restore_tag) if defined $matrix_restore_tag;
    undef $matrix_restore_tag;
}

sub matrix_restore_batch {
    undef $matrix_restore_tag;
    return if $matrix_privacy || $matrix_unloading || !%matrix_private_views;
    my $start = Time::HiRes::clock_gettime(Time::HiRes::CLOCK_MONOTONIC());
    for my $w (Irssi::windows()) {
        next unless exists $matrix_private_views{matrix_visual_window_key($w)};
        matrix_restore_one($w);
        return unless %matrix_private_views;
        if (Time::HiRes::clock_gettime(Time::HiRes::CLOCK_MONOTONIC()) - $start >= 0.004) {
            $matrix_restore_tag = Irssi::timeout_add_once(10,'matrix_restore_batch',0);
            return;
        }
    }
    %matrix_private_views = ();
}

sub matrix_privacy_sync {
    if ($matrix_privacy) {
        matrix_privacy_mask($_) for Irssi::windows();
    } elsif (%matrix_private_views && !$matrix_unloading) {
        matrix_restore_one(Irssi::active_win());
    }
}
sub matrix_privacy_print {
    return unless $matrix_privacy;
    my ($dest) = @_;
    matrix_privacy_mask($dest->{window}) if $dest && $dest->{window};
}
sub matrix_privacy_forget {
    delete $matrix_private_views{matrix_visual_window_key($_[0])} if %matrix_private_views;
}
sub matrix_privacy_restore {
    matrix_restore_cancel();
    if ($matrix_unloading) {
        matrix_restore_one($_) for Irssi::windows();
        %matrix_private_views = ();
        return;
    }
    matrix_restore_one(Irssi::active_win());
    $matrix_restore_tag = Irssi::timeout_add_once(10,'matrix_restore_batch',0)
        if %matrix_private_views;
}

# The active channel and Privacy share one timer, one palette and a single
# set of cells. Never keep a live window/view/line wrapper between frames.
{
my $letters = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ';
my (@streams, %stars, %painted);
my ($timer, $field, $last, $refresh_at, $mode, $paint_view, $paint_item);
my (@first_free, @ranges, $available, $seen, $revision, $owner, $space_retry_view);
my %star_areas = (light=>190, normal=>102, heavy=>56);
my %star_delays = (rare=>1.3, normal=>0.75, often=>0.12);
my %star_rare_limits = (light=>12, normal=>24, heavy=>40);
my %star_cycles = (slow=>1.8, normal=>1.0, fast=>0.45);
my %star_intensities = (soft=>['1.','1+','2*'], normal=>['1.','2+','3*'], bright=>['2.','3+','4*']);
# Columns per stream and a hard limit on simultaneous streams.
my %rain_densities = (light => [14,16], normal => [8,30], heavy => [4,48]);
# Minimum velocity, velocity range (rows/s) and timer interval (ms).
my %rain_rates = (slow => [2.4,2.1,120], normal => [5.0,4.0,80], fast => [17,14,32]);
my ($rain_density, $rain_speed) = ('normal', 'normal');
$revision = 0;

# Each stream owns a horizontal strip. Pick a fresh column only after
# the whole tail has passed below the chat. The outer columns stay free.
sub matrix_overlay_new_stream {
    my ($lo, $hi, $head) = @_;
    my $margin = $hi-$lo >= 3 ? 1 : 0;
    my $x = $lo + $margin + int(rand($hi - $lo - 2*$margin));
    my $text = join '', map { substr($letters, int(rand(36)), 1) } 1..64;
    return { lo=>$lo, hi=>$hi, x=>$x, head=>$head, rate=>rand(),
             length=>6+int(rand(5)), text=>$text };
}

sub matrix_overlay_make_streams {
    my ($w, $h) = @_;
    my ($step, $cap) = @{$rain_densities{$rain_density}};
    my $count = int(($w-2)/$step + 0.5);
    $count = 1 if $count < 1;
    $count = $cap if $count > $cap;
    @streams = ();
    # Start above row zero, staggered in time. The rightmost stream
    # starts immediately.
    my $spread = $h < 28 ? $h*0.65 : 18;
    for my $i (0 .. $count-1) {
        my $lo = 1 + int($i*($w-2)/$count);
        my $hi = 1 + int(($i+1)*($w-2)/$count);
        my $head = $i == $count-1 ? 0 : -rand($spread);
        push @streams, matrix_overlay_new_stream($lo, $hi, $head);
    }
}

# The trail advances vertically. A character stays fixed in its cell as
# it fades.
sub matrix_overlay_rain_frame {
    my ($w, $h, $now) = @_;
    matrix_overlay_make_streams($w, $h) unless @streams;
    my $dt = defined($last) ? $now - $last : 0;
    $last = $now;
    # A stalled session must not replay old frames on reconnect.
    $dt = 0 if $dt > 1 || $dt < 0;
    my ($min, $range) = @{$rain_rates{$rain_speed}};
    my %next;
    for my $s (@streams) {
        $s->{head} += $dt * ($min + $s->{rate}*$range);
        if ($s->{head} >= $h + $s->{length}) {
            $s = matrix_overlay_new_stream($s->{lo}, $s->{hi}, -rand(4));
        }
        next if $s->{head} < 0;
        my ($x, $top, $len) = ($s->{x}, int($s->{head}), $s->{length});
        for my $d (0 .. $len-1) {
            my $y = $top - $d;
            last if $y < 0;
            next if $y >= $h || $x < $first_free[$y];
            my $colour = $d == 0 ? 4 : $d <= 2 ? 3 : $d < $len-2 ? 2 : 1;
            $next{$y*$w+$x} = $colour . substr($s->{text}, $y % 64, 1);
        }
    }
    return \%next;
}

# Sampling by cell (not by row) gives long and short tails the same
# probability per column without allocating a full terminal-sized grid.
sub matrix_overlay_index {
    my ($w) = @_;
    @ranges = ();
    $available = 0;
    for my $y (0 .. $#first_free) {
        my $x = $first_free[$y] || 1;
        my $n = $w - 1 - $x;
        next if $n <= 0;
        push @ranges, [$available, $y*$w + $x];
        $available += $n;
    }
}

sub matrix_overlay_random_cell {
    my $rank = int rand($available);
    my ($lo, $hi) = (0, $#ranges);
    while ($lo < $hi) {
        my $mid = int(($lo+$hi+1)/2);
        if ($ranges[$mid][0] <= $rank) { $lo = $mid; }
        else { $hi = $mid-1; }
    }
    return $ranges[$lo][1] + $rank - $ranges[$lo][0];
}

# One immutable location per glint. Choose a new one only after extinction.
# A small gap around each star keeps the symbols visually separate.
sub matrix_overlay_twinkle {
    my ($w, $h, $now) = @_;
    my $target = int($available / $star_areas{$matrix_star_settings{density}} + 0.5);
    my $levels = $star_intensities{$matrix_star_settings{brightness}};
    my $cycle = $star_cycles{$matrix_star_settings{speed}};
    my $gap = $star_delays{$matrix_star_settings{frequency}};
    $target = 1 if $available && !$target;
    # Rare stays sparse even on a large, nearly empty terminal.
    my $rare = $matrix_star_settings{frequency} eq 'rare';
    # Scale with free space while keeping fewer slots than Normal.
    $target = int(($target+1)/2) if $rare;
    # Snapshot before expiry so the last star also gets a dark interval.
    my $first_rare = $rare && !%stars;
    my $limit = $rare ? $star_rare_limits{$matrix_star_settings{density}} : 120;
    $target = $limit if $target > $limit;
    my %next;
    for my $cell (keys %stars) {
        my ($start,$life) = @{$stars{$cell}};
        my $age = ($now - $start) / $life;
        if ($age >= 1 || $cell % $w < $first_free[int($cell/$w)]
                || keys(%stars) > $target) {
            delete $stars{$cell};
            next;
        }
        next if $age < 0;
        my $distance = abs($age - 0.5);
        $next{$cell} = $levels->[$distance < 0.10 ? 2 : $distance < 0.28 ? 1 : 0];
    }

    my $needed = $target - keys(%stars);
    return \%next if $needed <= 0;
    my $initial = $rare ? $first_rare : !%stars && !%painted;
    # Bound retries in very small or nearly full views.
    PLACE: for (1 .. 8*$needed) {
        my $cell = matrix_overlay_random_cell();
        for my $dy (-1..1) {
            my $row = $cell + $dy*$w;
            for my $i ($row-2 .. $row+2) {
                next PLACE if exists $stars{$i} || exists $painted{$i};
            }
        }
        # Frequency sets the dark interval. Speed scales the visible cycle only.
        my $delay = $initial && !%stars ? 0
            : $rare ? 0.85 + rand($gap)
            : $initial ? rand(1.65 + $gap) : rand($gap);
        $stars{$cell} = [$now + $delay, (2.1 + rand(1.7)) * $cycle];
        $next{$cell} = $levels->[0] if !$delay;
        last if --$needed == 0;
    }
    return \%next;
}

# TextBufferView's physical row count, including wrapping, is authoritative.
# Never use columns inside a line. Count UTF-8 bytes conservatively, guard
# nick decorations and skip wrapped rows, control bytes and /NAMES grids.
sub matrix_overlay_free_columns {
    my ($f) = @_;
    my ($v,$w,$h) = @$f{qw(view width height)};
    return [(1) x $h] if $matrix_privacy;
    my $line = $v->{startline};
    my $sub = $v->{subline} // 0;
    my ($y,$guard) = (0,0);
    my @free = (1) x $h;
    my $can_yield = !defined($space_retry_view) || $space_retry_view ne $f->{id};
    undef $space_retry_view;
    while ($line && $y < $h) {
        # No partial free-space map can be used to paint over a message.
        # Let the normal Rain/Stars timer retry the current view once
        # without yielding, even during sustained keyboard input.
        if ($can_yield && ($guard % 4) == 0 && matrix_render_input_waiting()) {
            $space_retry_view = $f->{id};
            return;
        }
        return if ++$guard > 2048;
        unless (($line->{info}{level} // 0) & $v->{hidden_level}) {
            my $cache = $v->get_line_cache($line);
            return unless $cache && $cache->{count} > 0;
            my $count = $cache->{count};
            my $n = $count - $sub;
            if ($n > 0) {
                my $start = $w;
                if ($count == 1 && !$sub) {
                    my $txt = $line->get_text(0);
                    my $fmt = eval { $line->get_format() };
                    if (defined($txt) && $txt !~ /[\x00-\x1f\x7f]/
                            && (!$fmt || ($fmt->{format} // '') !~ /^names(?:_|$)/)) {
                        $start = bytes::length($txt) + 3;
                    }
                }
                $free[$y++] = $start while $n-- > 0 && $y < $h;
            }
        }
        $sub = 0;
        $line = $line->next();
    }
    return if !defined($v->{ypos}) || $y != $v->{ypos}+1;
    return \@free;
}

# On a live channel, verify the current native viewport before drawing
# or erasing anything. In Privacy, require an already masked native view.
sub matrix_overlay_view {
    return if $netbar_matrix_running;
    my $win = Irssi::active_win() or return;
    my ($left, $w, $h) = netbar_matrix_geometry($win);
    return unless $h;
    my $v = $win->view() or return;
    my $id = join(':', $left, $w, $h, $v->{_irssi} // '');
    my $key;
    if ($matrix_privacy) {
        return unless ($v->{hidden_level} // 0) == -1;
        $id = "private:$id";
        $key = $id;
    }
    else {
        my $item = $win->{active};
        return unless netbar_item_kind($item) eq 'CHANNEL' && $v->{bottom}
            && $v->{width} == $w && $v->{height} == $h && $v->{buffer}
            && defined($v->{hidden_level}) && $v->{hidden_level} != -1;
        my $b = $v->{buffer};
        $id = join(':', $id, $win->{_irssi}, $item->{_irssi}, $b->{_irssi});
        $key = join(':', $id, $revision, $v->{hidden_level}, $v->{subline} // 0,
            $v->{ypos} // -1, $b->{lines_count} // 0,
            $v->{startline} ? $v->{startline}{_irssi} : 0,
            $b->{cur_line} ? $b->{cur_line}{_irssi} : 0);
    }
    return {view=>$v, width=>$w, height=>$h, left=>$left, id=>$id, key=>$key,
            owner=>$win->{_irssi}, item=>($win->{active}||{})->{_irssi}};
}

sub matrix_overlay_space {
    my ($f) = @_;
    return 1 if defined($seen) && $seen eq $f->{key};
    my $free = matrix_overlay_free_columns($f) or return;
    @first_free = @$free;
    matrix_overlay_index($f->{width}) if $mode eq 'stars';
    $seen = $f->{key};
    $refresh_at = 0;
    return 1;
}

# Clock and effect share one frame and one protected rectangle. Keep the
# encoded face until the displayed time, viewport or palette changes.
my %clock_digits = (
    0=>[qw(111 101 101 101 111)], 1=>[qw(010 110 010 010 111)],
    2=>[qw(111 001 111 100 111)], 3=>[qw(111 001 111 001 111)],
    4=>[qw(101 101 111 001 001)], 5=>[qw(111 100 111 001 111)],
    6=>[qw(111 100 111 101 111)], 7=>[qw(111 001 010 010 010)],
    8=>[qw(111 101 111 101 111)], 9=>[qw(111 101 111 001 111)],
    ':'=>[qw(0 1 0 1 0)]
);
my ($face, $face_drawn);
sub matrix_clock_pulse {
    matrix_defer_paint('effect',1) if ($mode // '') eq 'clock';
}

sub matrix_private_face {
    my ($left,$w,$h) = @_;
    my $sec = int(time);
    return $face if $face && $face->{sec} == $sec;
    my @t = localtime($sec);
    my $time = strftime(Irssi::settings_get_bool('matrix_clock_seconds')
        ? '%H:%M:%S' : '%H:%M', @t);
    my $date = strftime('%d.%m.%Y',@t);
    my $id = "$time/$date";
    if ($face && $face->{id} eq $id) {
        $face->{sec} = $sec;
        return $face;
    }
    my @lines;
    my $digits = length($time) == 5 ? 17 : 27;
    if ($h >= 11 && $w >= $digits*2+4) {
        for my $row (0..4) {
            my $bits = join '0', map { $clock_digits{$_}[$row] } split //, $time;
            push @lines, join '', map { $_ ? '██' : '  ' } split //, $bits;
        }
    } else {
        @lines = ($time);
    }
    my $wide = length $lines[0];
    $wide = length $date if $wide < length $date;
    push @lines, '', $date;
    my $x = int(($w-$wide)/2);
    my $y = int(($h-@lines)/2);
    my $out = "\e[0;".matrix_accent_ansi().";40m";
    for my $i (0..$#lines) {
        next unless length $lines[$i];
        $out .= "\e[0;97;40m" if $i == $#lines;
        $out .= "\e[".(3+$y+$i).';'.($left+1+int(($w-length($lines[$i]))/2)).'H'.$lines[$i];
    }
    utf8::encode($out) if utf8::is_utf8($out);
    return $face = {id=>$id, sec=>$sec, out=>$out, x=>$x-2, right=>$x+$wide+2,
                    y=>$y-1, bottom=>$y+@lines+1};
}

sub matrix_overlay_paint {
    my ($left, $w, $next, $repaint) = @_;
    my @runs = ('', '', '', '', '');
    my $clock_run = '';
    if ($matrix_privacy) {
        my $f = matrix_private_face($left,$w,scalar @first_free);
        for my $cell (keys %$next) {
            my $x = $cell % $w;
            next if $x < $f->{x} || $x >= $f->{right};
            my $y = int($cell/$w);
            delete $next->{$cell} if $y >= $f->{y} && $y < $f->{bottom};
        }
        # The face has its own SGR and is appended last, even with a
        # custom effect tint. All glyphs are single-cell UTF-8 characters.
        $clock_run = $f->{out} if $repaint || ($face_drawn // '') ne $f->{id};
    }
    for my $cell (keys %painted) {
        next if exists $next->{$cell};
        # A new message may already occupy a formerly animated cell.
        next if $cell % $w < $first_free[int($cell/$w)];
        $runs[0] .= "\e[" . (3 + int($cell/$w)) . ';' . ($left+1+$cell%$w) . 'H ';
    }
    for my $cell (keys %$next) {
        my $glyph = $next->{$cell};
        next if !$repaint && ($painted{$cell} // '') eq $glyph;
        $runs[substr($glyph,0,1)] .= "\e[" . (3 + int($cell/$w)) . ';'
            . ($left+1+$cell%$w) . 'H' . substr($glyph,1,1);
    }
    $runs[4] .= $clock_run if length $clock_run;
    if (!grep { length } @runs) {
        %painted = %$next;
        return;
    }
    my $tint = $mode eq 'stars' ? $matrix_star_settings{colour} : $matrix_rain_colour;
    if (matrix_write_runs($tint, @runs)) {
        %painted = %$next;
        $face_drawn = $face->{id} if $matrix_privacy;
    }
}

sub matrix_overlay_reset {
    undef $face;
    undef $face_drawn;
    @streams = ();
    %stars = ();
    %painted = ();
    undef $field;
    undef $space_retry_view;
    undef $paint_view;
    undef $paint_item;
    @first_free = ();
    @ranges = ();
    undef $seen;
    undef $owner;
    undef $last;
    $refresh_at = 0;
}

# KICK and PART can detach a channel while Irssi keeps its view. That
# empty window is no longer an overlay target. Repaint the same view
# before dropping the cell map, without erasing any new text by hand.
sub matrix_overlay_release_item {
    return if $matrix_privacy || $matrix_unloading || !defined $owner || !defined $paint_item;
    my $win=Irssi::active_win();
    return unless $win && ($win->{_irssi}//'') eq $owner;
    return if (($win->{active}||{})->{_irssi}//'') eq $paint_item;
    my $v=eval { $win->view() };
    my $redraw=%painted && $v && ($v->{_irssi}//'') eq ($paint_view//'')
        && ($v->{hidden_level}//0) != -1 && !$netbar_matrix_running;
    matrix_cancel_paint('effect') if $matrix_paint_waiting{effect};
    matrix_overlay_reset();
    if ($redraw) {
        $v->redraw();
        nicklist_screen_after_redraw();
    }
}

sub matrix_overlay_frame {
    return if $matrix_unloading || $netbar_sidebar_layout_guard || $netbar_matrix_running
        || !$netbar_sidebar_layout_ready || $matrix_refresh_freeze_depth
        || defined($netbar_mouse_resize_tag) || $force_layout;
    return if defined($netbar_matrix_screen_attached) && !$netbar_matrix_screen_attached;
    return if matrix_defer_paint('effect');
    matrix_overlay_release_item() unless $matrix_privacy;
    my $f = matrix_overlay_view();
    unless ($f) {
        matrix_overlay_reset() if defined $field;
        return;
    }
    if (($field // '') ne $f->{id}) {
        matrix_overlay_reset();
        $field = $f->{id};
        $owner = $f->{owner};
        $paint_view = $f->{view}{_irssi};
        $paint_item = $f->{item};
        return unless $matrix_privacy;  # Allow one native frame after a switch.
    }
    return unless matrix_overlay_space($f);
    my ($left, $w, $h) = @$f{qw(left width height)};
    my $now = Time::HiRes::clock_gettime(Time::HiRes::CLOCK_MONOTONIC());
    my $next = $mode eq 'clock' ? {}
             : $mode eq 'stars' ? matrix_overlay_twinkle($w,$h,$now)
                               : matrix_overlay_rain_frame($w,$h,$now);
    # Repair any cells cleared by a native repaint, without redrawing Irssi.
    my $refresh = $now >= $refresh_at;
    $refresh_at = $now + 1 if $refresh;
    matrix_overlay_paint($left, $w, $next, $refresh);
}

sub matrix_overlay_stop {
    matrix_overlay_release_item();
    matrix_cancel_paint('effect');
    Irssi::timeout_remove($timer) if defined $timer;
    undef $timer;
    if ((%painted || defined $face_drawn) && defined $field) {
        my $f = eval { matrix_overlay_view() };
        # Clearing stale coordinates directly can split a native escape
        # or erase new text. Let the live view repaint its own contents.
        if (!$matrix_unloading && $f && $f->{id} eq $field) {
            eval { $f->{view}->redraw() };
            nicklist_screen_after_redraw() unless $matrix_privacy;
            matrix_author_queue();
        }
    }
    matrix_overlay_reset();
}

# Fail closed on an unfamiliar native view. The optional effect must never
# disable the main script, in particular its Privacy submission guards.
sub matrix_overlay_tick {
    return if eval { matrix_overlay_frame(); 1 };
    matrix_overlay_stop();
    netbar_navigation_notice('MATRIX: Effect paused. Check the window layout.')
        unless $matrix_privacy || $matrix_unloading;
}

sub matrix_private_effect {
    return 'off' unless Irssi::settings_get_bool('matrix_privacy_effect_enabled');
    return lc(Irssi::settings_get_str('matrix_privacy_effect') // '') eq 'stars'
        ? 'stars' : 'rain';
}

sub matrix_channel_effect {
    return 'off' unless Irssi::settings_get_bool('matrix_channel_effect_enabled');
    return lc(Irssi::settings_get_str('matrix_channel_effect') // '') eq 'stars' ? 'stars' : 'rain';
}

sub matrix_overlay_sync {
    # Read preferences at setup/command boundaries, never in the frame loop.
    my $colour = lc(Irssi::settings_get_str('matrix_rain_colour') // '');
    $colour = 'style' unless exists $matrix_effect_tints{$colour};
    if ($colour ne $matrix_rain_colour) {
        $matrix_rain_colour = $colour;
        $refresh_at = 0 if defined($mode) && $mode eq 'rain';
    }
    my $speed = lc(Irssi::settings_get_str('matrix_rain_speed') // '');
    my $density = lc(Irssi::settings_get_str('matrix_rain_density') // '');
    $speed = 'normal' unless exists $rain_rates{$speed};
    $density = 'normal' unless exists $rain_densities{$density};
    my $retime = $speed ne $rain_speed;
    my $old_cycle = $matrix_star_settings{speed};
    my $old_gap = $matrix_star_settings{frequency};
    if (matrix_stars_read()) {
        # Preserve live positions for colour changes. Redraw even unchanged glyphs.
        $refresh_at = 0;
        %stars = () if $old_cycle ne $matrix_star_settings{speed}
            || $old_gap ne $matrix_star_settings{frequency};
    }
    # Leave the painted map intact. The next frame erases only free cells
    # left behind when the number of columns changes.
    @streams = () if $density ne $rain_density;
    ($rain_density, $rain_speed) = ($density, $speed);
    my $next = 'off';
    if (!$matrix_unloading && $matrix_style ne 'minimal'
            && Irssi::settings_get_bool('matrix_motion_enabled')) {
        my $win = Irssi::active_win();
        $next = $matrix_privacy ? matrix_private_effect()
            : $win && netbar_item_kind($win->{active}) eq 'CHANNEL'
            ? matrix_channel_effect() : 'off';
    }
    $next = 'clock' if $matrix_privacy && !$matrix_unloading && $next eq 'off';
    if (defined $timer && $mode eq $next) {
        return unless ($retime && $mode eq 'rain')
            || ($mode eq 'stars' && $old_cycle ne $matrix_star_settings{speed});
        # Keep each stream's position and random velocity. Replace the timer
        # without replaying the previous interval at the new speed.
        Irssi::timeout_remove($timer);
        undef $timer;
        undef $last;
    }
    else {
        matrix_overlay_stop();
        $mode = $next;
        return if $mode eq 'off';
    }
    matrix_defer_paint('effect',1) if $matrix_privacy && !$matrix_unloading;
    return if $mode eq 'clock'; # reuse the existing one-second status pulse
    my $ms = $mode eq 'stars'
        ? ($matrix_star_settings{speed} eq 'fast' ? 80 : 140) : $rain_rates{$rain_speed}[2];
    $timer = Irssi::timeout_add($ms, 'matrix_overlay_tick', 0);
}

# Tuning Rain never replaces Stars or resumes a paused effect. Explicit
# on/off refers to the current context. Rain settings are shared across both contexts.
sub netbar_command_rain {
    my ($arg) = @_;
    $arg = lc($arg // '');
    $arg =~ s/\A +| +\z//g;
    if ($arg eq 'on' || $arg eq 'off') {
        my $current = $matrix_privacy ? matrix_private_effect() : matrix_channel_effect();
        return if $arg eq 'off' && $current ne 'rain';
        my $choice = $arg eq 'on' ? 'rain' : 'off';
        return $matrix_privacy ? matrix_private_select($choice) : matrix_channel_select($choice);
    }
    if ($arg =~ /\Acolou?r +([a-z]+)\z/ && ($1 eq 'style' || exists $matrix_effect_tints{$1})) {
        matrix_setting_str('matrix_rain_colour', $1);
        matrix_overlay_sync();
    }
    elsif ($arg =~ /\Aspeed +(slow|normal|fast)\z/) {
        matrix_setting_str('matrix_rain_speed', $1);
        matrix_overlay_sync();
    }
    elsif ($arg =~ /\A(?:density +)?(light|normal|heavy)\z/) {
        matrix_setting_str('matrix_rain_density', $1);
        matrix_overlay_sync();
    }
    elsif ($arg ne 'status' && length $arg) {
        return if $matrix_privacy;
        return netbar_navigation_notice('MATRIX: /rain colour '.join('|', @{$matrix_star_choices{colour}}).
            ', /rain light | normal | heavy, /rain speed slow | normal | fast, /rain on | off | status');
    }
    return if $matrix_privacy;
    my $state = matrix_channel_effect() ne 'rain' ? 'off'
        : !matrix_motion_allowed() ? 'paused' : 'on';
    return if $matrix_menu_applying;
    netbar_navigation_notice("MATRIX: Rain $state, speed $rain_speed, density $rain_density, colour $matrix_rain_colour.");
}
sub matrix_menu_rain_speed   { return $rain_speed; }
sub matrix_menu_rain_density { return $rain_density; }

sub matrix_rain_status {
    return "rain-speed=$rain_speed, rain-density=$rain_density, rain-colour=$matrix_rain_colour";
}

sub matrix_overlay_focus {
    return if $matrix_privacy || $matrix_unloading || $netbar_sidebar_layout_guard;
    my $win=Irssi::active_win();
    netbar_matrix_finish() if $netbar_matrix_running && $netbar_matrix_effect && $win
        && matrix_visual_window_key($win) eq $netbar_matrix_effect->{window}
        && (($win->{active}||{})->{_irssi}//'') ne $netbar_matrix_effect->{item};
    matrix_overlay_release_item();
    ++$revision;
    matrix_nick_colours_focus();
    matrix_overlay_sync();
}

sub matrix_overlay_changed {
    my ($win) = @_;
    $matrix_text_pending = 1;
    matrix_defer_paint('cursor',1) if $matrix_privacy && !$matrix_unloading;
    # Irssi keeps receiving lines into the masked view until the deadline.
    matrix_author_queue($win) if $win;
    ++$revision if defined($owner) && $win && ($win->{_irssi} // '') eq $owner;
}

sub matrix_overlay_invalidate {
    matrix_author_queue();
    ++$revision;
    if ($matrix_privacy && !$matrix_unloading) {
        $refresh_at = 0;
        matrix_defer_paint('effect',1);
    }
}

sub matrix_channel_select {
    my ($choice) = @_;
    if ($choice =~ /\A(?:rain|stars|on|off)\z/) {
        matrix_setting_str('matrix_channel_effect', $choice)
            if $choice eq 'stars' || $choice eq 'rain';
        matrix_setting_bool('matrix_channel_effect_enabled', $choice ne 'off' ? 1 : 0);
        matrix_overlay_sync() unless $matrix_privacy;
    }
    return if $matrix_privacy;
    my $paused = matrix_motion_allowed() ? '' : ' (motion paused)';
    return if $matrix_menu_applying;
    netbar_navigation_notice('MATRIX: Channel effect ' . matrix_channel_effect()
        . $paused . '. /matrix effect rain | stars | off | on');
}

sub matrix_private_select {
    my ($choice) = @_;
    if ($choice eq 'stars' || $choice eq 'rain') {
        matrix_setting_str('matrix_privacy_effect', $choice);
    }
    matrix_setting_bool('matrix_privacy_effect_enabled', $choice ne 'off' ? 1 : 0);
    matrix_overlay_sync() if $matrix_privacy;
    return if $matrix_privacy;
    return if $matrix_menu_applying;
    netbar_navigation_notice('MATRIX: Privacy effect ' . matrix_private_effect() . '.');
}
}

my ($matrix_unlock_tag, $matrix_saved_entry, $matrix_saved_pos, $matrix_draft_owner);

sub matrix_cancel_unlock {
    Irssi::timeout_remove($matrix_unlock_tag) if defined $matrix_unlock_tag;
    undef $matrix_unlock_tag;
}

# Under load Irssi can treat a mouse report and the following command as
# one pasted line. Never forward that line or execute the part after a click.
sub matrix_guard_mouse_line {
    my ($line) = @_;
    return unless defined $line;
    # A busy terminal can deliver Ctrl-U and a slash command in one paste.
    # A literal Ctrl-U before '/' means the editor never cleared the draft.
    # Never run the suffix or send the combined line.
    if (index($line, "\x15/") >= 0) {
        Irssi::signal_stop();
        netbar_navigation_notice('MATRIX: Draft and command arrived together. Line blocked.');
        return;
    }
    return unless index($line, "\e[") >= 0;
    return unless $line =~ /\e\[(?:<|M)/;
    Irssi::signal_stop();
    netbar_navigation_notice('MATRIX: Mouse input mixed with text. Line blocked. Please try again.');
}

# Block commands before alias expansion. Also catch submissions that bypass
# "send command" and arrive as text directly, including bulk paste.
sub matrix_private_text {
    return if $matrix_unloading;
    return matrix_away_editor_line($_[0]) if matrix_away_typing();
    return matrix_name_line($_[0]) if matrix_profile_typing();
    return matrix_guard_mouse_line($_[0]) unless $matrix_privacy;
    Irssi::signal_stop();
    matrix_cancel_unlock();
}

sub matrix_private_command {
    return if $matrix_unloading;
    if (matrix_profile_typing() || matrix_away_typing()) {
        my $line = $_[0] // '';
        return if $line =~ m{\A/\^?matrixmouse(?:sgr|xterm) *\z}i;
        return if !$_[1] && !$_[2] && $line =~ m{\A/\^(?:redraw|(?:format|statusbar|bind|window) [^\r\n]+)\z}i;
        return matrix_away_editor_line($line) if matrix_away_typing();
        return matrix_name_line($line);
    }
    return matrix_guard_mouse_line($_[0]) unless $matrix_privacy;
    my ($line) = @_;
    $line //= '';
    return if $line =~ m{\A/\^?matrixmouse(?:sgr|xterm) *\z}i;
    # Keep the script's silent layout/format operations available during
    # resizes. Never pass arbitrary silent commands through this filter.
    return if !$_[1] && !$_[2] && $line =~ m{\A/\^(?:redraw|(?:format|statusbar|bind|window) [^\r\n]+)\z}i;
    Irssi::signal_stop();
    matrix_private_control($line);
}

sub matrix_private_control {
    my ($line) = @_;
    matrix_cancel_unlock();
    # Local preset changes only. Do not pass input back to the command parser.
    return matrix_command_stars($1) if $line =~ m{\A/matrix +stars +([a-z]+(?: +[a-z]+)?) *\z}i;
    return netbar_command_rain($1) if $line =~ m{\A/(?:matrix +)?rain +(on|off|colou?r +[a-z]+|speed +(?:slow|normal|fast)|(?:density +)?(?:light|normal|heavy)) *\z}i;
    return unless $line =~ m{\A/matrix +((?:privacy +(?:on|off|effect +(?:rain|stars|on|off))|style +(?:classic|neon|amber|ice|minimal)|motion +(?:on|off))) *\z}i;
    my $option = lc $1;
    $option =~ s/ +/ /g;
    if ($option eq 'privacy off') {
        # Keep the filter up for the rest of the same multiline paste.
        $matrix_unlock_tag = Irssi::timeout_add_once(120, sub {
            undef $matrix_unlock_tag;
            matrix_privacy_set(0) if $matrix_privacy && !$matrix_unloading;
        }, undef);
        return;
    }
    netbar_command_matrix($option);
}

sub matrix_privacy_entry {
    my ($enable, $mouse) = @_;
    if ($enable && $mouse) {
        $matrix_draft_owner = matrix_visual_window_key(Irssi::active_win());
        $matrix_saved_entry = Irssi::parse_special('$L') // '';
        $matrix_saved_pos = Irssi::gui_input_get_pos();
    }
    # Never carry a line typed under the mask into a live IRC window.
    my $restore = !$enable && defined $matrix_draft_owner
        && $matrix_draft_owner eq matrix_visual_window_key(Irssi::active_win());
    Irssi::gui_input_set($restore ? $matrix_saved_entry : '');
    if (!$enable) {
        Irssi::gui_input_set_pos($matrix_saved_pos) if $restore && defined $matrix_saved_pos;
        undef $matrix_draft_owner;
        undef $matrix_saved_entry;
        undef $matrix_saved_pos;
    }
}

sub matrix_privacy_set {
    my ($enable, $mouse) = @_;
    return if $enable == $matrix_privacy;
    matrix_cancel_unlock();
    %matrix_private_activity = ();
    matrix_restore_cancel();
    matrix_copy_cancel() if $enable;
    matrix_name_end();
    matrix_privacy_entry($enable, $mouse);
    matrix_overlay_stop();
    matrix_with_frozen_refresh(sub {
        netbar_matrix_cancel();
        netbar_matrix_input_cancel();
        netbar_mouse_reset_gesture();
        matrix_stop_number_timer();
        undef $matrix_nick_menu;
        $matrix_inbox = '';
        undef $matrix_menu;
        if ($enable) {
            $matrix_privacy = 1;
            matrix_privacy_hold();
            matrix_privacy_sync();
        }
        else {
            matrix_privacy_restore();
            $matrix_privacy = 0;
            matrix_privacy_release();
        }
        netbar_sidebar_forget_buffer();
        netbar_refresh_all();
        Irssi::statusbar_items_redraw('matrix_sidebar_topic');
        matrix_redraw_bottom_rows_now(1);
        nicklist_privacy_redraw();
        # On unlock the active view, sidebar, topic, input and margin
        # have their own refreshes. Clearing the terminal a second time
        # creates a blank intermediate screen, especially over SSH.
        Irssi::command('^redraw') if $enable;
    });
    # Commit the mask before the first deferred paint, even on a busy tty.
    netbar_matrix_input_cursor_commit() if $enable;
    nicklist_screen_after_redraw();
    matrix_nick_colours_focus() unless $enable;
    matrix_overlay_sync();
    netbar_matrix_input_cursor_apply();
}

sub matrix_controls_mode {
    my $mode = lc(Irssi::settings_get_str('matrix_controls') // '');
    return $mode eq 'full' ? 'full' : 'off';
}

sub matrix_command_controls {
    my ($mode) = @_;
    if ($mode =~ /\A(?:full|off)\z/) {
        if ($mode ne matrix_controls_mode()) {
            netbar_mouse_reset_gesture();
            matrix_setting_str('matrix_controls', $mode);
            $netbar_sidebar_width_dirty = 1;
            netbar_refresh_all();
        }
    }
    elsif ($mode ne '' && $mode ne 'status') {
        return netbar_navigation_notice('MATRIX: /matrix controls full | off');
    }
    return if $matrix_privacy;
    return if $matrix_menu_applying;
    netbar_navigation_notice('MATRIX: controls ' . matrix_controls_mode()
        . '. /matrix controls full | off');
}

sub matrix_command_palette {
    my ($choice)=@_;
    return if $matrix_privacy || $matrix_unloading;
    if (defined $choice && $choice =~ /\A(?:auto|16|256)\z/ && $choice ne $matrix_colour_mode) {
        matrix_setting_str('matrix_colours',$choice);
        matrix_colour_mode_read();
        matrix_palette_repaint();
    }
    return if $matrix_menu_applying;
    netbar_navigation_notice('MATRIX: Colours '.ucfirst($matrix_colour_mode).' | /matrix colours auto | 16 | 256');
}
sub matrix_palette_repaint {
    return if $matrix_unloading;
    netbar_matrix_cancel();
    netbar_matrix_input_cancel();
    matrix_overlay_stop();
    matrix_with_frozen_refresh(sub {
        matrix_stop_number_timer();
        matrix_nick_colours_read();
        matrix_apply_event_formats('refresh');
        netbar_sidebar_forget_buffer();
        netbar_refresh_all();
        nicklist_make();
    });
    matrix_nick_colours_refresh();
    matrix_overlay_sync();
    nicklist_screen_after_redraw();
}
sub matrix_set_style {
    my ($style) = @_;
    if (!exists $matrix_styles{$style}) {
        return netbar_navigation_notice("MATRIX: style $matrix_style. /matrix style classic|neon|minimal|ice|amber");
    }
    return if $matrix_style eq $style;
    matrix_overlay_stop();
    matrix_with_frozen_refresh(sub {
        netbar_matrix_cancel();
        netbar_matrix_input_cancel();
        matrix_stop_number_timer();
        matrix_setting_str('matrix_style', $style);
        matrix_load_style();
        matrix_apply_event_formats('refresh');
        netbar_sidebar_forget_buffer();
        netbar_refresh_all();
        nicklist_make();
    });
    matrix_overlay_sync();
    matrix_nick_colours_refresh() if $matrix_nick_palette eq 'style';
}

sub matrix_command_motion {
    my ($choice) = @_;
    if ($choice eq 'off' || $choice eq 'on') {
        matrix_overlay_stop();
        matrix_with_frozen_refresh(sub {
            netbar_matrix_cancel();
            netbar_matrix_input_cancel();
            matrix_stop_number_timer();
            matrix_setting_bool('matrix_motion_enabled', $choice eq 'on' ? 1 : 0);
            netbar_sidebar_forget_buffer();
            netbar_refresh_all();
        });
    }
    matrix_overlay_sync();
    return if $matrix_privacy;
    my $state = matrix_motion_allowed() ? 'on'
        : $matrix_style eq 'minimal' ? 'paused by minimal style' : 'off';
    return if $matrix_menu_applying;
    netbar_navigation_notice('MATRIX: motion ' . $state . '. /matrix motion on|off');
}

# Local diagnostics only. A matching script name suggests an overlap and
# cannot prove it. Do not query servers or print addresses, hosts or nicknames.
sub matrix_doctor {
    return if $matrix_privacy;
    netbar_mouse_update_terminal_size();
    my $v = eval { Irssi::parse_special('$J') } || 'unknown';
    my $term = $ENV{TERM} // 'unknown';
    $term =~ s/[^a-zA-Z0-9._+-]//g;
    my $palette = $matrix_has_palette ? '256' : '16';
    my $screen = length($ENV{STY} // '') ? 'yes' : netbar_matrix_in_screen() ? 'screen TERM only' : 'no';
    my $panel = netbar_sidebar_window();
    my $width = $panel ? int($panel->{width} // 0) : 0;
    my $panel_state = !Irssi::settings_get_bool('network_statusbars_enabled') ? 'off'
        : !$panel ? 'CHECK: unavailable' : !$netbar_sidebar_layout_ready ? 'settling' : "$width cols";
    my $mouse = $netbar_mouse_binding_conflict ? 'CHECK: external mouse binding'
        : !Irssi::settings_get_bool('matrix_mouse_enabled') ? 'off'
        : $netbar_mouse_tracking ? 'on, ' . netbar_mouse_protocol() : 'CHECK: tracking inactive';
    my $motion = matrix_motion_allowed() ? 'on' : 'off';
    my $transitions = matrix_motion_allowed() && Irssi::settings_get_bool('matrix_enabled')
        && (!netbar_matrix_in_screen() || Irssi::settings_get_bool('matrix_screen_transition_enabled'))
        ? netbar_matrix_transition_mode() : 'off';
    my $own = __PACKAGE__;
    $own =~ s/^Irssi::Script:://;
    my @overlap;
    for my $pkg (sort keys %Irssi::Script::) {
        $pkg =~ s/::$//;
        next if $pkg eq $own;
        push @overlap, $pkg if $pkg =~ /\A(?:matrix(?:_\d.*)?|matrix_(?:rain|stars|snow)|nicklist|mouse|mouse_events|adv_windowlist|awl|windowlist|pm_unread|network_statusbars|prv_guard)\z/i;
    }
    my $overlap = @overlap ? 'CHECK: ' . join(', ', @overlap) : 'no known overlaps';
    my @lines = (
        "MATRIX $MATRIX_RELEASE  /  Irssi $v",
        "TERM $term, palette $palette (".($matrix_colour_mode eq 'auto' ? 'Auto, estimated' : 'forced')."), GNU Screen $screen",
        "Irssi area ${netbar_mouse_screen_width}x${netbar_mouse_screen_height}, left panel $panel_state",
        'Nicklist ' . nicklist_doctor_summary(),
        'Matrix profile ' . matrix_profile_label() . ' / Auto Save ' . (matrix_auto_on() ? 'On' : 'Off'),
        "Mouse $mouse",
        (Irssi::settings_get_bool('scrollback_format') ? "Nick colours $matrix_nick_palette"
            : 'Nick colours require /set scrollback_format ON.'),
        "Style $matrix_style, motion $motion, transitions $transitions",
        "Scripts (name check): $overlap",
        "Memory: streamed source (Perl)",
    );
    for my $line (@lines) {
        netbar_navigation_notice(netbar_format_dynamic_text($line));
    }
}

sub matrix_profile_refresh {
    my ($before) = @_;
    netbar_matrix_cancel();
    netbar_matrix_input_cancel();
    matrix_overlay_stop();
    matrix_stop_number_timer();
    netbar_mouse_reset_gesture();
    guard_clear_guard_state() if !Irssi::settings_get_bool('prv_guard_enabled') && $before->{prv_guard_enabled};
    guard_clear_ctcp_state() if $before->{prv_guard_ctcp_mode} ne Irssi::settings_get_str('prv_guard_ctcp_mode');
    matrix_with_frozen_refresh(sub {
        matrix_colour_mode_read();
        matrix_load_style();
        matrix_apply_event_formats('refresh');
        netbar_channel_settings_load();
        matrix_nick_colours_read();
        netbar_sidebar_forget_buffer();
        $netbar_sidebar_width_dirty = 1;
        netbar_refresh_all();
        Irssi::statusbar_items_redraw('matrix_sidebar_clock');
        matrix_redraw_bottom_rows_now(1);
    });
    my $mode = matrix_menu_nicklist_mode();
    if ($mode ne 'fifo') {
        my $want = uc(Irssi::settings_get_str('nicklist_automode') // '');
        if ($want eq 'SCREEN' && length($ENV{STY}//'') && length(nicklist_screen_binary())) {
            nicklist_screen_start() if $mode ne 'screen';
        } elsif ($mode eq 'screen') {
            nicklist_off();
        }
    }
    nicklist_read_settings();
    nicklist_make();
    netbar_mouse_apply_setting();
    matrix_nick_colours_refresh();
    matrix_overlay_sync();
    Irssi::command('^redraw');
    netbar_matrix_input_cursor_apply();
    netbar_schedule_refresh();
}

sub matrix_profile_command {
    my $args = lc($_[0] // '');
    return if $matrix_privacy || $matrix_unloading;
    if ($args eq '' || $args eq 'list') {
        my @names = eval { matrix_profile_names() };
        return matrix_profile_error($@) if $@;
        @names = map { matrix_profile_selected($_) ? '%G'.$_.'%n' : $_ } @names;
        return netbar_navigation_notice('MATRIX: Active profile: '.matrix_profile_label()
            .'. Saved: '.(@names ? join(', ',@names) : '(none)').'.');
    }
    if ($args =~ /\Aautosave\s+(on|off)\z/) {
        my $on = $1 eq 'on' ? 1 : 0;
        return unless matrix_auto_commit($on);
        return netbar_navigation_notice('MATRIX: Auto Save '.($on ? 'On' : 'Off').' for '.matrix_profile_label().'.');
    }
    if ($args =~ /\Arename\s+([a-z0-9][a-z0-9_-]{0,15})\s+([a-z0-9][a-z0-9_-]{0,15})\z/) {
        return matrix_profile_edit('rename',$1,$2);
    }
    if ($args =~ /\A(save|load)(?:\s+([a-z0-9][a-z0-9_-]{0,15}))?\z/) {
        return matrix_profile_run($1, $2 // matrix_profile_current());
    }
    return matrix_profile_run($args) if $args eq 'reset' || $args eq 'import';
    netbar_navigation_notice('MATRIX: /matrix profile list | save NAME | load NAME | autosave on|off | rename OLD NEW | reset | import');
}

sub netbar_command_matrix {
    my ($data) = @_;
    $data //= '';
    $data =~ s/^\s+|\s+$//g;

    return matrix_log_command($1 // '') if $data =~ /\Alogs?(?:\s+(.+))?\z/i;
    return matrix_profile_command($1 // '') if $data =~ /\Aprofiles?(?:\s+(.+))?\z/i;
    return matrix_menu_open() if lc($data) eq 'menu';
    return matrix_menu_close() if lc($data) eq 'menu off';
    return matrix_doctor() if lc($data) eq 'doctor';
    return matrix_command_motion(lc($1 // 'status')) if $data =~ /^motion(?:\s+(on|off|status))?$/i;
    return matrix_command_whois(lc($1 // '')) if $data =~ /\Awhois(?: +(status|active))?\z/i;
    return matrix_command_nick_colours($1) if $data =~ /\Anickcolou?rs(?: +(.*))?\z/i;
    return matrix_command_stars($1) if $data =~ /\Astars(?: +(.*))?\z/i;
    return netbar_command_rain($1) if $data =~ /\Arain(?: +(.*))?\z/i;
    return matrix_channel_select(lc($1 // 'status')) if $data =~ /\Aeffect(?: +(rain|stars|on|off|status))?\z/i;
    return matrix_private_select(lc $1) if $data =~ /\Aprivacy +effect +(rain|stars|on|off)\z/i;
    if ($data =~ /^privacy(?:\s+(on|off|status))?$/i) {
        my $request = lc($1 // 'status');
        return matrix_privacy_set($request eq 'on' ? 1 : 0) unless $request eq 'status';
        return netbar_navigation_notice('MATRIX: Privacy OFF.') unless $matrix_privacy;
        return;
    }
    return matrix_command_controls(lc($1 // '')) if $data =~ /^controls(?:\s+(.*))?$/i;
    return matrix_command_palette(lc($1 // '')) if $data =~ /\Acolou?rs(?:\s+(.*))?\z/i;
    return matrix_set_style(lc($1 // '')) if $data =~ /^style(?:\s+(.*))?$/i;
    return netbar_command_inbox('all') if lc($data) eq 'unread';
    return netbar_command_inbox('next') if lc($data) eq 'next';

    if ($data eq '' || lc($data) eq 'status') {
        my $state = Irssi::settings_get_bool('matrix_enabled')
            ? 'ON' : 'OFF';
        my $mode = uc(netbar_matrix_transition_mode());
        my $screen_transition = Irssi::settings_get_bool('matrix_screen_transition_enabled')
            ? 'ON' : 'OFF';
        my $screen_input = Irssi::settings_get_bool('matrix_screen_input_enabled') ? 'ON' : 'OFF';
        my $duration = Irssi::settings_get_int('matrix_duration_ms');
        my $input_state = Irssi::settings_get_bool('matrix_input_enabled')
            ? 'ON' : 'OFF';
        my $input_flash = Irssi::settings_get_int('matrix_input_flash_ms');
        my $cursor_style = uc(netbar_matrix_cursor_style());
        Irssi::print(
            'Matrix: style=' . $matrix_style
            . ', nick-colours=' . $matrix_nick_palette
            . ', controls=' . matrix_controls_mode()
            . ', privacy-effect=' . matrix_private_effect()
            . ', channel-effect=' . matrix_channel_effect()
            . ', ' . matrix_rain_status()
            . ', stars: ' . matrix_stars_status()
            . ', motion=' . (matrix_motion_allowed() ? 'ON' : 'OFF')
            . ', transition=' . $state . ', mode=' . $mode
            . ' (' . $duration . ' ms), screen-transition=' . $screen_transition
            . ', screen-input=' . $screen_input
            . ', startup=' . (matrix_motion_allowed() && !netbar_matrix_in_screen() ? 'ON' : 'OFF') . ', input=' . $input_state
            . ' (glyph ' . $input_flash . ' ms), cursor='
            . $cursor_style . ' (solid green, no blink).'
            . (!matrix_motion_allowed() ? ' Motion paused.' : netbar_matrix_in_screen()
                ? ' GNU Screen: startup paused; input '
                    . ($screen_input eq 'ON' && $input_state eq 'ON' ? 'allowed' : 'paused')
                    . '; transitions '
                    . ($screen_transition eq 'ON' && $state eq 'ON' ? 'allowed.' : 'paused.')
                : '')
        );
        return;
    }

    if ($data =~ /^screen\s+input\s+(on|off|status)$/i) {
        my $argument = lc($1);
        if ($argument ne 'status') {
            my $enabled = $argument eq 'on' ? 1 : 0;
            matrix_setting_bool('matrix_screen_input_enabled', $enabled);
            netbar_matrix_input_cancel() if !$enabled && netbar_matrix_in_screen();
        }
        return if $matrix_menu_applying;
        Irssi::print('Matrix: screen-input='
            . (Irssi::settings_get_bool('matrix_screen_input_enabled') ? 'ON' : 'OFF')
            . '; follows input=' . (Irssi::settings_get_bool('matrix_input_enabled') ? 'ON' : 'OFF')
            . '. GNU Screen startup remains paused; transitions unchanged.');
        return;
    }

    if ($data =~ /^screen\s+(on|off|status)$/i) {
        my $argument = lc($1);
        if ($argument ne 'status') {
            my $enabled = $argument eq 'on' ? 1 : 0;
            matrix_setting_bool('matrix_screen_transition_enabled', $enabled);
            undef $netbar_matrix_pending_join if !$enabled && netbar_matrix_in_screen();
            netbar_matrix_cancel()
                if !$enabled && netbar_matrix_in_screen()
                    && $netbar_matrix_running && length($netbar_matrix_target_name);
        }
        return if $matrix_menu_applying;
        Irssi::print('Matrix: screen-transition='
            . (Irssi::settings_get_bool('matrix_screen_transition_enabled') ? 'ON' : 'OFF')
            . '; follows transition=' . (Irssi::settings_get_bool('matrix_enabled') ? 'ON' : 'OFF')
            . ', mode=' . uc(netbar_matrix_transition_mode())
            . '. GNU Screen startup remains paused; input permission unchanged.');
        return;
    }

    if (lc($data) eq 'on') {
        matrix_setting_bool('matrix_enabled', 1);
        Irssi::print(
            'Matrix: transitions enabled in ' . uc(netbar_matrix_transition_mode())
            . ' mode; startup and typing effects unchanged.'
        );
        return;
    }

    if (lc($data) eq 'off') {
        matrix_setting_bool('matrix_enabled', 0);
        undef $netbar_matrix_pending_join;
        # Cancel only an in-progress channel/JOIN transition. An empty target is
        # the startup overlay and is deliberately not controlled by this switch.
        netbar_matrix_cancel()
            if $netbar_matrix_running && length($netbar_matrix_target_name);
        return if $matrix_menu_applying;
        Irssi::print('Matrix: transitions disabled; selected mode, startup and typing effects remain unchanged.');
        return;
    }

    if (lc($data) eq 'window' || lc($data) eq 'join') {
        my $mode = lc($data);
        matrix_setting_str('matrix_transition_mode', $mode);
        undef $netbar_matrix_pending_join;
        matrix_setting_bool('matrix_enabled', 1);
        netbar_matrix_cancel()
            if $netbar_matrix_running && length($netbar_matrix_target_name);
        return if $matrix_menu_applying;
        Irssi::print(
            $mode eq 'window'
                ? 'Matrix: WINDOW mode - animation when switching to an existing channel from the sidebar; /j and /join stay immediate. Typing effect unchanged.'
                : 'Matrix: JOIN mode - sidebar channel switching is immediate; animation runs only for /j and /join. Typing effect unchanged.'
        );
        return;
    }

    if ($data =~ /^duration\s+(\d+)$/i) {
        my $duration = int($1);
        if ($duration < 180 || $duration > 900) {
            Irssi::print('Matrix: duration must be between 180 and 900 ms.');
            return;
        }
        matrix_setting_int('matrix_duration_ms', $duration);
        return if $matrix_menu_applying;
        Irssi::print('Matrix: transition duration set to ' . $duration . ' ms.');
        return;
    }

    if ($data =~ /^cursor(?:\s+(block|underscore|_|status))?$/i) {
        my $argument = defined($1) ? lc($1) : '';
        my $style = netbar_matrix_cursor_style();

        if ($argument eq 'status') {
            Irssi::print(
                'Matrix cursor: ' . uc($style) . ', solid green, no blink.'
            );
            return;
        }

        if ($argument eq 'block') {
            $style = 'block';
        }
        elsif ($argument eq 'underscore' || $argument eq '_') {
            $style = 'underscore';
        }
        else {
            $style = $style eq 'block' ? 'underscore' : 'block';
        }

        matrix_setting_str('matrix_cursor_style', $style);
        netbar_matrix_input_cursor_apply();
        return if $matrix_menu_applying;
        Irssi::print(
            'Matrix cursor: '
            . ($style eq 'block' ? 'BLOCK' : 'UNDERSCORE (_)')
            . ', solid green, no blink.'
        );
        return;
    }

    if ($data =~ /^input\s+(on|off)$/i) {
        my $enabled = lc($1) eq 'on' ? 1 : 0;
        matrix_setting_bool('matrix_input_enabled', $enabled);
        netbar_matrix_input_cancel() unless $enabled;
        return if $matrix_menu_applying;
        Irssi::print('Matrix input glyph effect: ' . ($enabled ? 'enabled.' : 'disabled.')
            . (netbar_matrix_in_screen() && !netbar_matrix_input_effects_allowed()
                ? ' GNU Screen: native input; use /matrix screen input on to permit the effect.' : ''));
        return;
    }

    if ($data =~ /^input\s+test$/i) {
        unless (netbar_matrix_input_effects_allowed()) {
            netbar_matrix_input_manual_test();
            return;
        }
        netbar_matrix_input_manual_test();
        Irssi::print('Matrix input: instant glyph test shown at the cursor.');
        return;
    }

    if ($data =~ /^input\s+duration\s+(\d+)$/i) {
        my $flash = int($1);
        if ($flash < 20 || $flash > 120) {
            Irssi::print('Matrix input duration must be between 20 and 120 ms.');
            return;
        }
        matrix_setting_int('matrix_input_flash_ms', $flash);
        return if $matrix_menu_applying;
        Irssi::print('Matrix input glyph duration set to ' . $flash . ' ms.');
        return;
    }

    Irssi::print('Usage: /matrix [on|off|window|join|status|controls full|controls off|screen on|screen off|screen status|screen input on|screen input off|screen input status|duration 180-900|cursor|cursor block|cursor underscore|input on|input off|input test|input duration 20-120]');
}

# -------------------------------------------------------------------------
# Clickable network sidebar
# -------------------------------------------------------------------------

sub netbar_mouse_update_terminal_size {
    my ($columns, $rows);

    eval {
        require Term::ReadKey;
        ($columns, $rows) = Term::ReadKey::GetTerminalSize(*STDOUT);
    };

    if (!$columns || !$rows) {
        my $winsize = '';
        if (open my $tty, '+<', '/dev/tty') {
            if (ioctl($tty, 0x5413, $winsize)) {
                my ($r, $c) = unpack('S4', $winsize);
                $columns = $c if !$columns && $c;
                $rows = $r if !$rows && $r;
            }
            close $tty;
        }
    }

    $columns = int($ENV{COLUMNS})
        if !$columns && defined($ENV{COLUMNS}) && $ENV{COLUMNS} =~ /\A\d+\z/;
    $rows = int($ENV{LINES})
        if !$rows && defined($ENV{LINES}) && $ENV{LINES} =~ /\A\d+\z/;

    $columns ||= $netbar_mouse_screen_width || 0;
    $rows ||= $netbar_mouse_screen_height || 24;

    $columns = int($columns // 0);
    $rows = int($rows // 0);
    $columns = 0 if $columns < 1;
    $rows = 24 if $rows < 1;
    $columns = $MATRIX_MAX_TERMINAL_COLUMNS
        if $columns > $MATRIX_MAX_TERMINAL_COLUMNS;
    $rows = $MATRIX_MAX_TERMINAL_ROWS
        if $rows > $MATRIX_MAX_TERMINAL_ROWS;

    $netbar_mouse_screen_width = $columns if $columns > 0;
    $netbar_mouse_screen_height = $rows;
    return $netbar_mouse_screen_height;
}

sub netbar_mouse_capture_timeout {
    undef $netbar_mouse_chat_click;
    undef $netbar_mouse_press_target;
    undef $netbar_mouse_drag;
    $netbar_mouse_timeout_tag = undef;
    $netbar_mouse_status = -1;
    $netbar_mouse_sgr_status = -1;
    $netbar_mouse_sgr_buffer = '';
    @netbar_mouse_sgr_press = ();
    $netbar_mouse_sgr_press_time = 0;
}

sub netbar_mouse_arm_capture_timeout {
    if ($netbar_mouse_timeout_tag) {
        Irssi::timeout_remove($netbar_mouse_timeout_tag);
    }
    $netbar_mouse_timeout_tag = Irssi::timeout_add_once(
        250,
        'netbar_mouse_capture_timeout',
        0,
    );
}

sub netbar_mouse_protocol {
    # SGR 1006 has decimal coordinates and therefore works past column/row 223.
    # VT200 remains enabled as a transparent fallback for older terminals.
    return 'sgr1006+vt200';
}

sub netbar_mouse_tracking_enable {
    return if $netbar_mouse_tracking || $netbar_mouse_binding_conflict;

    netbar_mouse_tracking_rearm();
}

sub netbar_mouse_tracking_rearm {
    return if $netbar_mouse_binding_conflict;
    return unless Irssi::settings_get_bool('matrix_mouse_enabled');

    $netbar_mouse_tracking = 1;
    netbar_mouse_tracking_commit() unless matrix_defer_paint('mouse',1);
}

# Keep the requested state separate from what was actually sent. Multiple
# resize/attach/toggle requests in a frame become one terminal update.
sub netbar_mouse_tracking_commit {
    if (!$netbar_mouse_tracking || $matrix_unloading || $netbar_mouse_binding_conflict
            || !Irssi::settings_get_bool('matrix_mouse_enabled')) {
        return unless $netbar_mouse_wire_tracking;
        my $wire = "\e[?1016l\e[?1015l\e[?1006l\e[?1005l\e[?1003l\e[?1002l\e[?1001l\e[?1000l\e[?9l";
        $wire .= "\eP\e[?1006l\e[?1000l\e\\" if netbar_matrix_in_screen();
        $netbar_mouse_wire_tracking = 0 if netbar_matrix_write($wire);
        return;
    }
    # Keep Screen's own mouse parser disabled. DCS targets the outer terminal.
    my $wire = "\e[?9l\e[?1001l\e[?1002l\e[?1003l\e[?1005l\e[?1006l\e[?1015l\e[?1016l\e[?1000l";
    my $enable = "\e[?1000h\e[?1006h";
    $wire .= netbar_matrix_in_screen() ? "\eP$enable\e\\" : $enable;
    $netbar_mouse_wire_tracking = netbar_matrix_write($wire);
    $netbar_mouse_tracking = 0 unless $netbar_mouse_wire_tracking;
}

sub netbar_mouse_tracking_disable {
    undef $netbar_mouse_chat_click;
    undef $netbar_mouse_press_target;
    undef $netbar_mouse_drag;
    return unless $netbar_mouse_tracking || $netbar_mouse_wire_tracking;
    $netbar_mouse_tracking = 0;
    netbar_mouse_tracking_commit() unless matrix_defer_paint('mouse',1);
    $netbar_mouse_status = -1;
    $netbar_mouse_sgr_status = -1;
    $netbar_mouse_sgr_buffer = '';
    @netbar_mouse_sgr_press = ();
    $netbar_mouse_sgr_press_time = 0;
}

sub netbar_mouse_apply_setting {
    return unless $netbar_mouse_installed;
    if (Irssi::settings_get_bool('matrix_mouse_enabled')) {
        netbar_mouse_tracking_enable();
    }
    else {
        netbar_mouse_tracking_disable();
    }
}

sub netbar_mouse_command_xterm {
    return unless Irssi::settings_get_bool('matrix_mouse_enabled');

    $netbar_mouse_sgr_status = -1;
    $netbar_mouse_sgr_buffer = '';
    $netbar_mouse_status = 0;
    netbar_mouse_arm_capture_timeout();
}

sub netbar_mouse_command_sgr {
    return unless Irssi::settings_get_bool('matrix_mouse_enabled');

    $netbar_mouse_status = -1;
    $netbar_mouse_sgr_status = 0;
    $netbar_mouse_sgr_buffer = '';
    netbar_mouse_arm_capture_timeout();
}

sub netbar_mouse_resolve_item {
    my ($hitbox) = @_;
    return undef unless $hitbox;

    my $tag = $hitbox->{tag} // '';
    my $name = $hitbox->{name} // '';
    return undef unless length($tag) && length($name);

    my $server = Irssi::server_find_tag($tag);
    return undef unless $server && $server->{connected};

    my $connection = $hitbox->{connection} // '';
    return undef unless length($connection)
        && matrix_connection_identity($server) eq $connection;

    if (($hitbox->{type} // '') eq 'CHANNEL') {
        my $channel = eval { $server->channel_find($name) };
        return $channel if $channel && $channel->{joined}
            && (!defined($hitbox->{item_id}) || ($channel->{_irssi} // '') eq $hitbox->{item_id});
    }
    elsif (($hitbox->{type} // '') eq 'QUERY') {
        return eval { $server->query_find($name) };
    }

    return undef;
}

sub netbar_mouse_sync_layout_for_click {
    netbar_mouse_update_terminal_size();

    my $geometry_changed = 0;
    $geometry_changed = 1
        if $netbar_mouse_layout_width > 0
        && $netbar_mouse_screen_width > 0
        && $netbar_mouse_layout_width != $netbar_mouse_screen_width;
    $geometry_changed = 1
        if $netbar_mouse_layout_height > 0
        && $netbar_mouse_screen_height > 0
        && $netbar_mouse_layout_height != $netbar_mouse_screen_height;

    # A queued sidebar refresh can also make old hitboxes point at the wrong
    # channel after JOIN/PART/PM expansion. Resolve that before accepting a click.
    if ($geometry_changed || $force_layout || defined($refresh_timer)) {
        if (defined $refresh_timer) {
            Irssi::timeout_remove($refresh_timer);
            undef $refresh_timer;
        }
        $force_layout = 1 if $geometry_changed;
        netbar_refresh_all();
    }

    return $netbar_mouse_screen_height;
}

sub netbar_mouse_sync_tracking {
    netbar_mouse_apply_setting();
}

sub netbar_mouse_focus_network {
    my ($network) = @_;
    return 0 unless defined($network) && length($network);
    my $item = netbar_resolve_remembered_item($network)
        || netbar_fallback_item_for_network($network);
    return 1 if $item && netbar_focus_item($item);
    return netbar_focus_network_status($network);
}

sub netbar_mouse_sidebar_hitbox_at {
    my ($x, $y) = @_;
    return undef unless defined($x) && defined($y);
    return undef unless $netbar_sidebar_mouse_width > 1
        && $netbar_sidebar_mouse_height > 0;
    return undef if $x < 0 || $y < 0;
    return undef if $x >= $netbar_sidebar_mouse_width - 1;
    return undef if $y >= $netbar_sidebar_mouse_height;

    my $sidebar = netbar_sidebar_window();
    return undef unless $sidebar;
    return undef unless int($sidebar->{width} // -1)
        == $netbar_sidebar_mouse_width;
    return undef unless int($sidebar->{height} // -1)
        == $netbar_sidebar_mouse_height;

    my $target = $netbar_sidebar_mouse_rows[$y];
    return undef unless $target;
    my $kind = $target->{mouse_kind} // '';
    return undef unless length($kind);

    if ($kind eq 'menu_page') {
        return {type=>'MATRIX_MENU', name=>'page', direction=>$target->{page},
            action=>$x < int(($netbar_sidebar_mouse_width-1)/2) ? -1 : 1};
    }
    return $target->{panel_hit} if $kind eq 'panel';
    my $start = int($target->{mouse_x_start} // 0);
    my $end = int($target->{plain_length} // 0) - 1;
    $end = $netbar_sidebar_mouse_width - 2
        if $end >= $netbar_sidebar_mouse_width - 1;
    my $action = 'row';
    if ($kind eq 'channel' && defined($target->{control_x}) && $x >= $target->{control_x}) {
        my $offset = $x - $target->{control_x};
        return undef if $offset > 4 || $offset % 2;
        $action = substr($target->{controls}, int($offset / 2), 1);
        return undef if $action eq ' ';
    }
    else {
        return undef if $x < $start || $x > $end;
    }

    if ($kind eq 'launcher') {
        return {type=>'MATRIX_MENU', name=>'toggle', direction=>'open'};
    }
    if ($kind eq 'privacy') {
        return undef if $x > $target->{privacy_end};
        return { type => 'PRIVACY', name => $target->{privacy_state} };
    }
    if ($kind eq 'channel') {
        return {
            type       => 'CHANNEL',
            item_id    => $target->{mouse_id},
            action     => $action,
            tag        => $target->{mouse_tag} // '',
            name       => $target->{mouse_name} // '',
            connection => $target->{mouse_connection} // '',
        };
    }
    if ($kind eq 'status') {
        return {
            type    => 'STATUS',
            network => $target->{mouse_network} // '',
        };
    }
    if ($kind eq 'network') {
        return {
            type    => $target->{collapsed} ? 'EXPAND_NETWORK'
                : defined($target->{fold_start}) && $x >= $target->{fold_start}
                ? 'FOLD_NETWORK' : 'NETWORK',
            network => $target->{mouse_network} // '',
        };
    }
    if ($kind eq 'query') {
        return {
            type       => 'QUERY',
            tag        => $target->{mouse_tag} // '',
            name       => $target->{mouse_name} // '',
            connection => $target->{mouse_connection} // '',
        };
    }
    if ($kind eq 'pm_page') {
        return { type => 'PM_PAGE', network => $target->{mouse_network},
            direction => $target->{mouse_direction} };
    }
    if ($kind eq 'overflow') {
        return {
            type      => 'SCROLL',
            direction => $target->{mouse_direction} // '',
        };
    }
    return undef;
}

# Coordinates already exclude the terminal's one-based wire origin. Offset 2
# is the historical/default calibration; increasing N selects N-2 rows lower.
sub netbar_mouse_calibrated_y {
    my ($y) = @_;
    return undef unless defined $y;
    my $offset = Irssi::settings_get_int('matrix_mouse_offset');
    $offset = 2 if $offset < 0 || $offset > 20;
    return $y + $offset - 2;
}


# Most sessions have two top bars and five footer rows. Extra root/window
# bars change the screen origin. In that case consult the enabled bars,
# without printing their listing or guessing which neighbour was clicked.
sub matrix_mouse_chat_top {
    my ($sidebar, $window) = @_;
    my ($sh,$wh) = (int($sidebar->{height} // 0),int($window->{height} // 0));
    return 2 if $sh == $netbar_mouse_screen_height && $wh + 7 == $sh;
    return if $matrix_ui_read || !$sh || !$wh;
    my $read = $matrix_ui_read = { names=>{}, geometry=>[] };
    Irssi::signal_add_first('print format', \&matrix_capture_ui_info);
    my $ok = eval { Irssi::command('statusbar'); 1 };
    Irssi::signal_remove('print format', \&matrix_capture_ui_info);
    undef $matrix_ui_read;
    return unless $ok;
    my ($side,$chat,$top) = (0,0,0);
    for my $bar (@{$read->{geometry}}) {
        my ($type,$place,$visible) = @$bar;
        return unless ($type // '') =~ /\A(?:root|window)\z/
            && ($place // '') =~ /\A(?:top|bottom)\z/
            && ($visible // '') =~ /\A(?:always|active|inactive)\z/;
        ++$side if $type eq 'root' || $visible ne 'active';
        next if $type eq 'window' && $visible eq 'inactive';
        ++$chat;
        ++$top if $place eq 'top';
    }
    return unless $sh + $side == $netbar_mouse_screen_height
        && $wh + $chat == $netbar_mouse_screen_height;
    return $top;
}

sub matrix_chat_author_span {
    my ($window,$line,$format) = @_;
    $format ||= eval { $line->get_format() };
    return undef unless $format && ($format->{module} // '') eq 'fe-common/core'
        && ($format->{format} // '') =~ /\Apubmsg(?:_me|_hilight)?(?:_channel)?\z/;
    my $plain = matrix_decode_valid_utf8($line->get_text(0));
    my $server = Irssi::server_find_tag($format->{server_tag} // '');
    return undef unless $server && $server->{connected};
    my $target = $format->{target} // '';
    my $source = $server->channel_find($target);
    return undef unless $source && $source->{joined};
    my $source_window = $source->window();
    return undef unless $source_window && $source_window->{_irssi} eq $window->{_irssi};
    my $nick = $format->{nick} // '';
    return undef unless length($nick) && $nick !~ /[\s\x00-\x1f\x7f,]/;
    return undef if matrix_irc_casefold($server, $nick)
        eq matrix_irc_casefold($server, $server->{nick});

    my @args = @{$format->{args} || []};
    my $nick_arg = $format->{format} =~ /_hilight/ ? 1 : 0;
    my $display_nick = matrix_decode_valid_utf8(Irssi::strip_codes($args[$nick_arg] // ''));
    return undef unless length($display_nick);
    my $render = sub {
        return matrix_decode_valid_utf8(Irssi::strip_codes($window->format_get_text(
            $format->{module}, $server, $target, $format->{format}, @_)));
    };
    my $body = $render->(@args);
    # Match the exact rendered message even when a theme adds a suffix.
    # Some 1.4.5 builds store </nick>/ while format_get_text returns <nick>.
    # Accept only that exact alternate framing and a unique full-body match.
    my $body_at = length($body) ? index($plain, $body) : -1;
    my $visible_body = $body;
    my $nick_extra_offset = 0;
    if ($body_at < 0 && $body =~ /\A<[^>]*\Q$display_nick\E> /) {
        my $decorated = $body;
        $decorated =~ s/\A</<\//;
        $decorated =~ s/>/>\//;
        my $at = index($plain, $decorated);
        if ($at >= 0) {
            $body_at = $at;
            $visible_body = $decorated;
            $nick_extra_offset = 1;
        }
    }
    return undef if $body_at < 0
        || index($plain, $visible_body, $body_at + 1) >= 0;

    # Render an equal-cell-width replacement author to locate the nick through
    # the current theme/alignment. Verify that ONLY that exact span changes.
    # This avoids guessing timestamp widths, mode prefixes or nick colours.
    my ($marker) = grep { index($display_nick, $_) < 0 } qw(~ ^ ! ? X Z);
    return undef unless defined $marker;
    $marker x= matrix_text_width($display_nick);
    return undef unless length($marker);
    $args[$nick_arg] = $marker;
    my $marked = $render->(@args);
    my $pos = 0;
    $pos++ while $pos < length($body) && $pos < length($marked)
        && substr($body, $pos, 1) eq substr($marked, $pos, 1);
    return undef unless substr($body, $pos, length($display_nick)) eq $display_nick
        && $marked eq substr($body, 0, $pos) . $marker
            . substr($body, $pos + length($display_nick));
    $pos += $body_at + $nick_extra_offset;
    my $start = matrix_text_width(substr($plain, 0, $pos));
    my $end = $start + matrix_text_width($display_nick);
    return {start=>$start, end=>$end, nick=>$nick, display=>$display_nick, plain=>$plain,
            source=>$source, server=>$server, target=>$target};
}

sub netbar_mouse_chat_nick_at {
    my ($x, $y) = @_;
    return undef if $matrix_unloading || $netbar_matrix_running;
    return undef unless defined($x) && defined($y)
        && Irssi::settings_get_bool('matrix_mouse_enabled')
        && Irssi::settings_get_bool('network_statusbars_enabled')
        && $netbar_sidebar_chrome_ready;
    my $window = Irssi::active_win();
    my $sidebar = netbar_sidebar_window();
    return undef unless $window && $sidebar && !netbar_sidebar_is_window($window);
    my $channel = $window->{active};
    return undef unless $channel && ($channel->{type} // '') eq 'CHANNEL';
    my $left = int($sidebar->{width} // 0) + 1; # native split divider
    return undef unless $left > 1 && $x >= $left;
    return undef unless $left + int($window->{width} // 0) == $netbar_mouse_screen_width;
    my $top = matrix_mouse_chat_top($sidebar, $window);
    return undef unless defined $top;
    my $col = $x - $left;
    my $row = $y - $top;
    return undef if $col < 0 || $col >= $window->{width}
        || $row < 0 || $row >= $window->{height};

    # Everything below is synchronous and read-only. Drop all native wrappers
    # on return, BEFORE a query can be created or focused by the caller.
    my $view = eval { $window->view() };
    return undef unless $view && $view->{startline};
    my $line = $view->{startline};
    my $subline = int($view->{subline} // 0);
    my $scanned = 0;
    while ($line && ++$scanned <= 4096) {
        unless (($line->{info}->{level} // 0) & ($view->{hidden_level} // 0)) {
            my $cache = $view->get_line_cache($line);
            return undef unless $cache && $cache->{count} > 0;
            # /CLEAR may leave startline fully above the visible view.
            # Native view_line_draw skips it when subline >= cache count.
            my $rows = $cache->{count} - $subline;
            $rows = 0 if $rows < 0;
            if ($row < $rows) {
                # The author is only on the first physical row; never match a
                # nick mentioned in a wrapped continuation or the message body.
                return undef unless $row == 0 && $subline == 0;
                last;
            }
            $row -= $rows;
        }
        $subline = 0;
        $line = $line->next();
    }
    return undef unless $line && $scanned <= 4096;
    my $span = matrix_chat_author_span($window, $line) or return undef;
    my ($start,$end,$nick,$plain,$source,$server) = @$span{qw(start end nick plain source server)};
    return undef if $col < $start || $col >= $end || $end > $view->{width};
    my $member = eval { $source->nick_find($nick) };
    return {
        type => 'CHAT_NICK', tag => $server->{tag}, name => $nick,
        network => netbar_focus_identity($source),
        item_id => $member ? $member->{_irssi} : '',
        chat_key => join("\0", matrix_connection_identity($server),
            $window->{_irssi}, $view->{buffer}->{_irssi}, $line->{_irssi},
            $line->{info}->{time}, $plain, $view->{startline}->{_irssi},
            $view->{subline}, $left, $view->{width}, $view->{height}, $y),
        connection => matrix_connection_identity($server),
    };
}

sub netbar_mouse_chat_open_query {
    my ($hitbox) = @_;
    my $server = Irssi::server_find_tag($hitbox->{tag});
    return unless $server && $server->{connected}
        && matrix_connection_identity($server) eq $hitbox->{connection};
    my $query = $server->query_find($hitbox->{name});
    unless ($query) {
        # /QUERY is available even when this build has no query_create XS
        # export. Never use /MSG: opening a conversation must send no message.
        my $tag = $server->{tag} // '';
        my $nick = $hitbox->{name} // '';
        return unless $tag =~ /\A[A-Za-z0-9_.:+-]+\z/
            && $nick =~ /\A[^\s\x00-\x1f\x7f,;]+\z/
            && $nick !~ /\A-/;
        return unless eval { Irssi::command('^query -' . $tag . ' ' . $nick); 1 };
        $server = Irssi::server_find_tag($hitbox->{tag});
        return unless $server && $server->{connected}
            && matrix_connection_identity($server) eq $hitbox->{connection};
        $query = $server->query_find($hitbox->{name});
    }
    netbar_focus_item($query) if $query;
}

sub netbar_mouse_hitbox_at {
    my ($x, $y) = @_;
    netbar_mouse_sync_layout_for_click();
    if ($matrix_privacy) {
        my $button = netbar_mouse_sidebar_hitbox_at($x, netbar_mouse_calibrated_y($y));
        return $button && $button->{type} eq 'PRIVACY' ? $button : undef;
    }
    # SCREEN controls are positioned absolutely, outside the chat and its
    # optional row calibration. Never interpret a panel click as a nickname.
    return nicklist_pager_hit($x, $y, $netbar_mouse_screen_width, $netbar_mouse_screen_height)
        if $x >= $netbar_mouse_screen_width;
    $y = netbar_mouse_calibrated_y($y);
    return netbar_mouse_sidebar_hitbox_at($x, $y)
        || netbar_mouse_chat_nick_at($x, $y);
}

sub netbar_mouse_left_click {
    my ($hitbox) = @_;
    return unless $hitbox;

    if (($hitbox->{type} // '') eq 'PRIVACY') {
        return if $hitbox->{name} != $matrix_privacy;
        # Ignore the second click of an accidental double click. It must
        # never reveal a view that was just masked for a screenshot.
        my $now = time();
        return if $matrix_privacy && $now < $matrix_privacy_mouse_guard;
        $matrix_privacy_mouse_guard = $matrix_privacy ? 0 : $now + 0.40;
        return matrix_privacy_set($matrix_privacy ? 0 : 1, 1);
    }
    return if $matrix_privacy;

    return matrix_menu_click($hitbox) if ($hitbox->{type} // '') eq 'MATRIX_MENU';
    if (($hitbox->{type} // '') eq 'NICK_MENU') {
        return nicklist_action($hitbox, $hitbox->{direction});
    }
    if (($hitbox->{type} // '') eq 'INBOX') {
        return unless $matrix_inbox;
        return matrix_inbox_open('click', $hitbox->{connection}) if $hitbox->{name} eq 'open';
        return netbar_command_inbox($hitbox->{name});
    }

    if (($hitbox->{type} // '') eq 'STATUS') {
        netbar_focus_network_status($hitbox->{network});
        return;
    }

    if (($hitbox->{type} // '') =~ /^(?:EXPAND|FOLD)_NETWORK$/) {
        netbar_set_collapsed($hitbox->{type} eq 'FOLD_NETWORK' ? 1 : 0, $hitbox->{network});
        return;
    }

    if (($hitbox->{type} // '') eq 'NETWORK') {
        netbar_mouse_focus_network($hitbox->{network});
        return;
    }

    if (($hitbox->{type} // '') eq 'NICK_PAGE') {
        nicklist_scroll($hitbox->{direction});
        return;
    }

    if (($hitbox->{type} // '') eq 'PM_PAGE') {
        matrix_pm_scroll_network($hitbox->{network}, $hitbox->{direction});
        return;
    }

    if (($hitbox->{type} // '') eq 'SCROLL') {
        my $direction = $hitbox->{direction} // '';
        if ($direction eq 'up') {
            netbar_sidebar_scroll_rows(-1);
        }
        elsif ($direction eq 'down') {
            netbar_sidebar_scroll_rows(1);
        }
        return;
    }

    my $item = netbar_mouse_resolve_item($hitbox);
    if ($item) {
        # Matrix is intentionally a mouse-only channel-to-channel transition.
        # Returning true means the click has already been handled.
        return if netbar_matrix_start_for_item($item);
        netbar_focus_item($item);
    }
    else {
        netbar_schedule_refresh();
    }
}

sub netbar_mouse_right_click {
    my ($hitbox) = @_;
    return unless $hitbox;
    return matrix_menu_back() if ($hitbox->{type} // '') eq 'MATRIX_MENU';
    if (($hitbox->{type} // '') eq 'CHAT_NICK') {
        # Only the author column and a live member of this exact channel.
        # A query may still be opened from history if the author has left.
        return unless length($hitbox->{item_id} // '');
        return nicklist_action({name=>$hitbox->{name}, chat_key=>$hitbox->{item_id},
            connection=>$hitbox->{network}}, 'menu');
    }
    return nicklist_action($hitbox,'menu') if ($hitbox->{type} // '') eq 'NICK_USER';
    if (($hitbox->{type} // '') eq 'NICK_MENU') {
        my $page = $hitbox->{action};
        return nicklist_action($hitbox, $page eq 'menu' ? 'close' : $page =~ /^filter_/ ? 'ignore' : 'menu');
    }
    return matrix_inbox_close() if ($hitbox->{type} // '') eq 'INBOX';

    if (($hitbox->{type} // '') =~ /^(?:FOLD_)?NETWORK$/) {
        netbar_set_collapsed(1, $hitbox->{network});
        return;
    }

    return unless ($hitbox->{type} // '') eq 'CHANNEL'
        || ($hitbox->{type} // '') eq 'QUERY';

    my $item = netbar_mouse_resolve_item($hitbox) or return;
    my $expected = netbar_focus_identity($item);
    return unless length $expected;
    my $members = matrix_window_members(eval { $item->window() });
    return unless $members && @$members;
    my $group = join(',', @$members);
    if (!$hitbox->{immediate_close}
        && Irssi::settings_get_bool('matrix_mouse_confirm_close')) {
        my $key = join("\0",
            $expected, $group,
            $hitbox->{type} // '',
            $hitbox->{tag} // '',
            $hitbox->{name} // '',
            $hitbox->{connection} // '',
        );
        my $now = time();
        if ($netbar_mouse_pending_close_key ne $key
            || $netbar_mouse_pending_close_until < $now) {
            $netbar_mouse_pending_close_key = $key;
            $netbar_mouse_pending_close_until = $now + 1.5;
            Irssi::print(
                'MATRIX: repeat right-click within 1.5 s to close the selected conversation.',
                Irssi::MSGLEVEL_CLIENTNOTICE(),
            );
            return;
        }
        $netbar_mouse_pending_close_key = '';
        $netbar_mouse_pending_close_until = 0;
    }

    if (netbar_focus_item($item) && netbar_focus_matches($expected)) {
        my $win = Irssi::active_win();
        my $live = matrix_window_members($win);
        return unless $live && join(',', @$live) eq $group;
        if (@$live == 1) {
            Irssi::command('^wc');
        }
        elsif ($hitbox->{type} eq 'CHANNEL') {
            # No arguments: native PART is scoped to the verified active item.
            $win->{active}->command('part');
        }
        elsif ($hitbox->{type} eq 'QUERY') {
            $win->{active}->destroy();
        }
    }
    netbar_schedule_refresh();
}

sub matrix_click_same_target {
    my ($a, $b) = @_;
    return 0 unless $a && $b;
    for my $field (qw(type tag name network direction chat_key connection action item_id)) {
        return 0 if ($a->{$field} // '') ne ($b->{$field} // '');
    }
    return 1;
}

# Match the visible state on both press and release, and check it again
# against the live channel. A timed mute can expire during a mouse gesture.
sub matrix_channel_control_click {
    my ($hit, $x, $y) = @_;
    my $action = $hit->{action} // '';
    return unless $action =~ /\A[PMHpmh]\z/;
    return if $matrix_privacy || $matrix_inbox || $matrix_nick_menu || $matrix_menu;
    my $mode = matrix_controls_mode();
    return if $mode eq 'off';
    my $channel = netbar_mouse_resolve_item($hit) or return;
    my $server = $channel->{server};
    my $key = netbar_channel_key($server, $channel->{name});
    return unless length $key;
    my $active = $action eq uc($action) ? 1 : 0;
    if (uc($action) eq 'P') {
        return if $active != ($pinned_channels{$key} ? 1 : 0);
        my $now = time();
        return if $matrix_last_pin && $now < $matrix_last_pin->{until}
            && $matrix_last_pin->{x} == $x && $matrix_last_pin->{y} == $y
            && $matrix_last_pin->{key} ne $key;
        $matrix_last_pin = { x => $x, y => $y, key => $key, until => $now + 0.30 };
        return netbar_set_pin(!$active, '', $server, $channel);
    }
    if (uc($action) eq 'M') {
        return if $active != (netbar_channel_is_muted($server, $channel->{name}) ? 1 : 0);
        return $active ? netbar_command_unmute('', $server, $channel)
                       : netbar_command_mute('', $server, $channel);
    }
    return if $active != (exists $matrix_hidden_channels{$key} ? 1 : 0);
    if ($active) { delete $matrix_hidden_channels{$key}; }
    else         { $matrix_hidden_channels{$key} = 1; }
    matrix_redraw_masks();
}

sub matrix_cancel_pressed_nick {
    my ($id) = @_;
    my $press = $netbar_mouse_press_target;
    undef $netbar_mouse_press_target if $press
        && (($press->{type} eq 'CHAT_NICK' && ($press->{item_id} // '') eq $id)
            || ($press->{type} =~ /\A(?:NICK_USER|NICK_MENU)\z/ && $press->{chat_key} eq $id));
    undef $netbar_mouse_chat_click if $netbar_mouse_chat_click
        && ($netbar_mouse_chat_click->{member} // '') eq $id;
}

sub netbar_mouse_begin_drag {
    my ($button, $x, $y) = @_;
    undef $netbar_mouse_drag;
    undef $netbar_mouse_press_target;
    return unless Irssi::settings_get_bool('matrix_mouse_enabled');
    my $during;
    if ($netbar_matrix_running) {
        undef $netbar_mouse_chat_click;
        # Only the conversation is covered. A fresh left press on a
        # visible channel or PM can interrupt the transition. Recheck
        # the same item after redraw, and again on release.
        return if $button != 0 || $matrix_privacy || $matrix_unloading;
        $during=netbar_mouse_sidebar_hitbox_at($x,netbar_mouse_calibrated_y($y));
        return unless $during && ($during->{type} eq 'QUERY' ||
            ($during->{type} eq 'CHANNEL' && ($during->{action}//'') eq 'row'));
        netbar_matrix_finish();
    }
    my $hitbox = netbar_mouse_hitbox_at($x, $y);
    return if $during && !matrix_click_same_target($during,$hitbox);
    undef $netbar_mouse_chat_click
        unless $button == 0 && $hitbox && ($hitbox->{type} // '') =~ /\A(?:CHAT_NICK|NICK_USER)\z/;
    $netbar_mouse_press_target = { %$hitbox } if $hitbox;
    return unless $button == 0;
    return unless $hitbox && ($hitbox->{type} // '') eq 'CHANNEL';
    return if $hitbox->{action} ne 'row';
    my $channel = netbar_mouse_resolve_item($hitbox);
    my $window = $channel ? eval { $channel->window() } : undef;
    return unless $window && $window->{refnum} > 1;
    $netbar_mouse_drag = {
        hitbox => { %$hitbox }, refnum => int($window->{refnum}),
        connection => $hitbox->{connection} // '',
        x => $x, y => $y, started => time(),
    };
}

sub netbar_mouse_drop_channel {
    my ($drag, $target) = @_;
    return unless $drag && $target && ($target->{type} // '') eq 'CHANNEL';
    return if ($target->{action} // 'row') ne 'row';
    return unless time() - $drag->{started} <= 15;
    my $source_item = netbar_mouse_resolve_item($drag->{hitbox});
    my $target_item = netbar_mouse_resolve_item($target);
    return unless $source_item && $target_item;
    # Resolve live connection identities before any refnum/history/save change.
    # Never swap channels across server connections, even if names match.
    my $source_identity = matrix_connection_identity($source_item->{server});
    my $target_identity = matrix_connection_identity($target_item->{server});
    return unless length($drag->{connection} // '')
        && $source_identity eq $drag->{connection}
        && length($target->{connection} // '')
        && $target_identity eq $target->{connection}
        && $source_identity eq $target_identity;
    my $source_tag = netbar_server_tag($source_item->{server});
    my $target_tag = netbar_server_tag($target_item->{server});
    return unless length($source_tag) && length($target_tag)
        && lc($source_tag) eq lc($target_tag);
    # Crossing the pin boundary would change numbers without swapping rows.
    if (%pinned_channels) {
        my $from_pin = $pinned_channels{netbar_channel_key($source_item->{server}, $source_item->{name})};
        my $to_pin = $pinned_channels{netbar_channel_key($target_item->{server}, $target_item->{name})};
        return netbar_navigation_notice('MATRIX: use /pin or /unpin before swapping across groups.')
            if !!$from_pin != !!$to_pin;
    }
    my $source_win = eval { $source_item->window() };
    my $target_win = eval { $target_item->window() };
    return unless $source_win && $target_win;
    my $source_num = int($source_win->{refnum});
    my $target_num = int($target_win->{refnum});
    return unless $source_num == $drag->{refnum} && $source_num > 1 && $target_num > 1;
    return if $source_num == $target_num;
    # Irssi swaps occupied numbers atomically. No intermediate focus change,
    # JOIN/PART, renumbering of other windows, or clearing of unread activity.
    $source_win->set_refnum($target_num);
    # Store names and expected numbers, never stale native object pointers.
    # Refnum changes invalidate the preceding record synchronously above.
    $netbar_channel_swap_undo = {
        source => { %{$drag->{hitbox}} }, target => { %$target },
        source_num => $source_num, target_num => $target_num,
    };
    $netbar_mouse_pending_close_key = '';
    $netbar_mouse_pending_close_until = 0;
    netbar_refresh_all();
    matrix_redraw_prompt_context();
    netbar_channel_order_save();
}

# During /SAVE expose the native preferences to Irssi's serializer.
# Never rewrite the config text or the user's main theme directly.
sub matrix_external_bind {
    my ($data) = @_;
    return if $matrix_writing_bind || $matrix_unloading;
    $data //= '';
    my ($option, $key, $action) =
        $data =~ /^\s*(?:(-delete|-reset)\s+)?("?[^"\s]+"?)(?:\s+(\S+))?/i;
    return unless defined($key) && (length($option // '') || length($action // ''));
    $key =~ s/^"|"$//g;
    return unless $key =~ /\A(?:\^X|mleft|mright|mup|mdown|meta-\[1;3[ABCD]|meta-\[[M<])\z/;
    $matrix_user_bound{$key} = 1;
    if ($key eq 'meta-[M' || $key eq 'meta-[<') {
        unless ($netbar_mouse_binding_conflict) {
            netbar_mouse_tracking_disable();
            Irssi::signal_remove('gui key pressed', \&netbar_mouse_key_hook)
                if $netbar_mouse_installed;
            $netbar_mouse_binding_conflict = 1;
        }
    }
}

# Snapshot deviations before /SAVE or UNLOAD. No writes or setup-changed
# signals here: UNLOAD still has live hooks and removes them in stages.
sub matrix_capture_native_changes {
    if ($matrix_timestamp_format_saved) {
        my $clock = Irssi::settings_get_str('timestamp_format');
        $matrix_previous_timestamp_format = $clock if $clock ne '%H:%M:%S';
    }
    $matrix_previous_hilight_nick_matches_everywhere = 0
        if $matrix_hilight_nick_matches_everywhere_saved
        && !Irssi::settings_get_bool('hilight_nick_matches_everywhere');
    $pmu_previous_autocreate_own_query = 0 unless Irssi::settings_get_bool('autocreate_own_query');
    $netbar_sidebar_autostick_saved = 1
        if $netbar_sidebar_autostick_owned && Irssi::settings_get_bool('autostick_split_windows');
}

sub matrix_restore_native_preferences {
    matrix_capture_native_changes();
    if ($matrix_timestamp_format_saved) {
        Irssi::settings_set_str('timestamp_format', $matrix_previous_timestamp_format);
    }
    if ($matrix_hilight_nick_matches_everywhere_saved) {
        Irssi::settings_set_bool('hilight_nick_matches_everywhere',
            $matrix_previous_hilight_nick_matches_everywhere ? 1 : 0);
    }
    Irssi::settings_set_bool('autocreate_own_query', $pmu_previous_autocreate_own_query ? 1 : 0);
    if ($netbar_sidebar_autostick_owned) {
        Irssi::settings_set_bool('autostick_split_windows', $netbar_sidebar_autostick_saved ? 1 : 0);
    }
}

my %matrix_runtime_prefs;
my $matrix_resume_chrome;
sub matrix_suspend_overlay {
    %matrix_runtime_prefs = map { $_ => Irssi::settings_get_bool($_) ? 1 : 0 }
        qw(autocreate_own_query autostick_split_windows hilight_nick_matches_everywhere);
    $matrix_runtime_prefs{timestamp_format} = Irssi::settings_get_str('timestamp_format');
    $matrix_resume_chrome = $netbar_sidebar_chrome_ready;
    matrix_with_frozen_refresh(sub {
        matrix_restore_saved_key_bindings();
        matrix_restore_native_preferences();
        matrix_restore_event_formats();
        matrix_disable_owned_statusbars(1);
        matrix_restore_saved_statusbars();
    });
}

sub matrix_resume_overlay {
    matrix_with_frozen_refresh(sub {
        for my $key (qw(autocreate_own_query autostick_split_windows hilight_nick_matches_everywhere)) {
            Irssi::settings_set_bool($key, $matrix_runtime_prefs{$key});
        }
        Irssi::settings_set_str('timestamp_format', $matrix_runtime_prefs{timestamp_format});
        matrix_apply_event_formats(1);
        if ($matrix_resume_chrome && netbar_sidebar_window()) {
            netbar_sidebar_reapply_chrome();
        }
        elsif (Irssi::settings_get_bool('network_statusbars_enabled')) {
            netbar_schedule_refresh();
        }
    });
    %matrix_runtime_prefs = ();
}
my $matrix_restore_mouse_keys = 0;
my $matrix_resume_keys_timer;

sub matrix_suspend_keys_for_save {
    netbar_matrix_finish() if $netbar_matrix_running;
    return if $matrix_unloading || $matrix_bindings_suspended;
    $matrix_restore_mouse_keys = $matrix_mouse_raw_bindings_installed;
    $matrix_bindings_suspended = 1;
    # Fall back to a timer if another script stops the save signal.
    $matrix_resume_keys_timer = Irssi::timeout_add_once(50, 'matrix_resume_keys_tick', 0);
    matrix_suspend_overlay();
    matrix_profile_suspend();
}

sub matrix_resume_keys_tick {
    undef $matrix_resume_keys_timer;
    matrix_resume_keys_after_save();
}

sub matrix_resume_keys_after_save {
    return unless $matrix_bindings_suspended;
    Irssi::timeout_remove($matrix_resume_keys_timer) if defined $matrix_resume_keys_timer;
    undef $matrix_resume_keys_timer;
    $matrix_bindings_suspended = 0;
    return if $matrix_unloading;
    local $matrix_writing_bind = 1;
    matrix_profile_resume();
    matrix_resume_overlay();
    Irssi::command('^bind ^X command MATRIXNETNEXT') unless $matrix_user_bound{'^X'};
    netbar_install_navigation_bindings();
    if ($matrix_restore_mouse_keys && !$netbar_mouse_binding_conflict) {
        Irssi::command('^bind meta-[M command MATRIXMOUSEXTERM');
        Irssi::command('^bind meta-[< command MATRIXMOUSESGR');
        $matrix_mouse_raw_bindings_installed = 1;
    }
}

sub matrix_keys_after_autosave {
    my ($filename, $automatic) = @_;
    return if $matrix_unloading || !$automatic || $matrix_bindings_suspended;
    return unless defined($filename) && length($filename);
    return if $filename =~ /[\x00-\x1f\x7f]/;
    # Native periodic autosave bypasses the command-save signal. Irssi
    # exposes only its post-save notification, so rewrite that same file
    # with the captured bindings. The nested explicit save is not automatic
    # and therefore cannot recurse here. Runtime keys are then reinstated.
    matrix_suspend_keys_for_save();
    my $ok = eval {
        Irssi::command('^save ' . matrix_irssi_quote_arg($filename));
        1;
    };
    my $error = $@;
    matrix_resume_keys_after_save();
    Irssi::print('MATRIX: could not restore saved keyboard bindings: ' . $error,
        Irssi::MSGLEVEL_CLIENTERROR()) unless $ok;
}

sub netbar_before_layout_save {
    netbar_matrix_finish() if $netbar_matrix_running;
    return if $matrix_unloading;
    my $panel = netbar_sidebar_window() or return;
    if ($netbar_sidebar_layout_guard || !netbar_sidebar_empty()) {
        Irssi::signal_stop();
        Irssi::print('MATRIX: layout not saved. Move conversations out of the panel and retry.');
        return;
    }
    netbar_sidebar_teardown(1);
    netbar_schedule_refresh();
    if (Irssi::window_find_name($SIDEBAR_NAME)) {
        Irssi::signal_stop();
        Irssi::print('MATRIX: layout not saved because the technical panel is still present.');
    }
}

sub netbar_channel_order_save {
    return unless Irssi::settings_get_bool('matrix_order_autosave');
    # Persist only user windows. Restore the transient split even on a save error.
    return if $netbar_sidebar_layout_guard;
    my $restore = netbar_sidebar_window();
    return if $restore && !netbar_sidebar_empty();
    # Until the next draw, the conversation still reports its old split
    # width. Preserve the combined width, especially for narrow terminals.
    my $content = $restore ? netbar_sidebar_content_window() : undef;
    my $full_width = $content && $content->{width} && $restore->{width}
        ? $content->{width} + $restore->{width} + $SIDEBAR_DIVIDER_WIDTH : undef;

    # Save the layout without the temporary panel, then restore it before
    # returning control to Irssi. This keeps the unsplit chat off screen.
    matrix_with_frozen_refresh(sub {
        netbar_sidebar_teardown(1) if $restore;
        my $ok = eval {
            die "technical panel still present" if Irssi::window_find_name($SIDEBAR_NAME);
            Irssi::command('^layout save');
            Irssi::command('^save');
            1;
        };
        my $error = $@;
        netbar_refresh_all($full_width) if $restore;
        Irssi::print("MATRIX: layout save skipped: $error") unless $ok;
    });
}

sub netbar_channel_swap_invalidate {
    return if $netbar_sidebar_layout_guard; # technical window creation and teardown
    undef $netbar_channel_swap_undo;
}

sub netbar_navigation_notice {
    my ($message) = @_;
    my $window = Irssi::active_win();
    $window = netbar_sidebar_content_window()
        if $window && netbar_sidebar_is_window($window);
    if ($window) {
        $window->print($message, Irssi::MSGLEVEL_CLIENTCRAP());
    }
    else {
        Irssi::print($message, Irssi::MSGLEVEL_CLIENTCRAP());
    }
}

sub netbar_command_undo {
    my ($data) = @_;
    if (defined($data) && $data =~ /\S/) {
        netbar_navigation_notice('MATRIX: /matrixundo - undo the last channel swap made with the mouse.');
        return;
    }
    my $undo = $netbar_channel_swap_undo;
    unless ($undo) {
        netbar_navigation_notice('MATRIX: no swap to undo (or the layout has changed).');
        return;
    }
    undef $netbar_channel_swap_undo;
    my $source = netbar_mouse_resolve_item($undo->{source});
    my $target = netbar_mouse_resolve_item($undo->{target});
    my $sw = $source ? eval { $source->window() } : undef;
    my $tw = $target ? eval { $target->window() } : undef;
    unless ($sw && $tw && $sw->{refnum} == $undo->{target_num}
            && $tw->{refnum} == $undo->{source_num}) {
        netbar_navigation_notice('MATRIX: layout changed; this swap cannot be undone.');
        return;
    }
    $sw->set_refnum($undo->{source_num});
    $netbar_mouse_pending_close_key = '';
    $netbar_mouse_pending_close_until = 0;
    netbar_refresh_all();
    matrix_redraw_prompt_context();
    netbar_channel_order_save();
    netbar_navigation_notice('MATRIX: last channel swap undone.');
}

sub matrix_command_hide   { matrix_set_channel_mask($_[0], 1); }
sub matrix_command_unhide { matrix_set_channel_mask($_[0], 0); }

sub matrix_set_channel_mask {
    my ($data, $hide) = @_;
    return if $matrix_unloading;
    $data //= '';
    $data =~ s/^\s+|\s+$//g;
    if (!$hide && lc($data) eq 'all') {
        %matrix_hidden_channels = ();
    }
    else {
        # Resolve the full request before making any change. Window numbers
        # can move, and an Irssi window can hold several channel items.
        unless ($data =~ /\A[1-9][0-9]{0,8}(?:\s+[1-9][0-9]{0,8})*\z/) {
            netbar_navigation_notice('MATRIX: /hide 24 [26 ...] | /unhide 24 [26 ...] | /unhide all');
            return;
        }
        my %wanted = map { $_ => 1 } split /\s+/, $data;
        my (%found, %keys);
        for my $ch (Irssi::channels()) {
            next unless $ch && $ch->{joined} && $ch->{server};
            my $win = eval { $ch->window() };
            next unless $win && $wanted{$win->{refnum}} && !netbar_sidebar_is_window($win);
            my $key = netbar_channel_key($ch->{server}, $ch->{name});
            next unless length $key;
            $found{$win->{refnum}} = 1;
            $keys{$key} = 1;
        }
        for my $number (split /\s+/, $data) {
            next if $found{$number};
            netbar_navigation_notice('MATRIX: no joined channel in window ' . $number . '. No changes made.');
            return;
        }
        for my $key (keys %keys) {
            if ($hide) { $matrix_hidden_channels{$key} = 1; }
            else       { delete $matrix_hidden_channels{$key}; }
        }
    }

    matrix_redraw_masks();
}

sub matrix_redraw_masks {
    # Keep successful commands out of the conversation. Repaint the complete
    # split and both labels together, even if focus and alert counts are unchanged.
    matrix_with_frozen_refresh(sub {
        $netbar_sidebar_width_dirty = 1;
        netbar_refresh_all();
        Irssi::statusbar_items_redraw('matrix_sidebar_topic');
        Irssi::statusbar_items_redraw('matrix_sidebar_blue_separator');
    });
}

sub netbar_command_find {
    my ($data) = @_;
    $data //= '';
    $data =~ s/^\s+|\s+$//g;
    unless (length $data) {
        netbar_navigation_notice('MATRIX: /matrixfind fragment | network/name | number - find channels and PMs.');
        return;
    }
    my (@matches, @exact);
    for my $item (Irssi::channels(), Irssi::queries()) {
        next unless $item && $item->{server} && length($item->{name} // '');
        next if netbar_item_kind($item) eq 'CHANNEL' && !$item->{joined};
        my $window = eval { $item->window() };
        next unless $window && !netbar_sidebar_is_window($window);
        my $name = $item->{name};
        my $tag = netbar_server_tag($item->{server});
        my $network = netbar_network_name_for_server($item->{server});
        my $folded = matrix_irc_casefold($item->{server}, $name);
        my $needle = matrix_irc_casefold($item->{server}, $data);
        my @labels = ($folded, lc($tag) . '/' . $folded, lc($network) . '/' . $folded);
        if ($data =~ m{\A([^/]+)/(.+)\z} && (lc($1) eq lc($tag) || lc($1) eq lc($network))) {
            $needle = lc($1) . '/' . matrix_irc_casefold($item->{server}, $2);
        }
        my $entry = { item => $item, number => int($window->{refnum}),
                      label => matrix_channel_hidden($item) ? "$tag/$matrix_hidden_label" : "$tag/$name" };
        if ($needle =~ /^\d+$/) {
            push @exact, $entry if $entry->{number} == $needle;
        }
        else {
            push @exact, $entry if grep { $_ eq $needle } @labels;
            push @matches, $entry if grep { index($_, $needle) >= 0 } @labels;
        }
    }
    my @found = sort { $a->{number} <=> $b->{number}
                          || $a->{label} cmp $b->{label} } (@exact ? @exact : @matches);
    unless (@found) {
        netbar_navigation_notice('MATRIX: no matching channel or PM found.');
        return;
    }
    if (@found == 1) {
        netbar_navigation_notice('MATRIX: conversation is no longer available.')
            unless netbar_focus_item($found[0]->{item});
        return;
    }
    netbar_navigation_notice('MATRIX: matches: ' . scalar(@found)
        . ' conversations. Use /matrixfind network/name or /matrixfind number:');
    # Literal substring matching: user input is never evaluated as regex/code.
    for my $entry (@found) {
        netbar_navigation_notice('  ' . $entry->{number} . '  ' . $entry->{label});
    }
}

sub netbar_mouse_event {
    my ($button, $x, $y, $old_button, $old_x, $old_y) = @_;

    my $chat_click = $netbar_mouse_chat_click;
    undef $netbar_mouse_chat_click;
    my $drag = $netbar_mouse_drag;
    undef $netbar_mouse_drag;
    my $pressed = $netbar_mouse_press_target;
    undef $netbar_mouse_press_target;

    return if $matrix_privacy && !($pressed && ($pressed->{type} // '') eq 'PRIVACY'
        && defined($button) && $button == 3 && defined($old_button) && $old_button == 0);

    # A release alone must not click through a running transition.
    return if $netbar_matrix_running;

    # Wheel navigation is retained from 3.5.71 and is active only while the
    # pointer is inside the real left pane. SGR and VT200 both use 64/65 here.
    if (defined($button)
        && (int($button) == 64 || int($button) == 65)) {
        if ($x >= $netbar_mouse_screen_width) {
            return nicklist_wheel($x, $y, $netbar_mouse_screen_width, $netbar_mouse_screen_height, int($button) == 64 ? -1 : 1);
        }
        return if $matrix_nick_menu;
        $y = netbar_mouse_calibrated_y($y);
        return if $x < 0 || $y < 0;
        return if $x >= $netbar_sidebar_mouse_width - 1
            || $y >= $netbar_sidebar_mouse_height;
        netbar_mouse_sync_layout_for_click();
        return if $x >= $netbar_sidebar_mouse_width - 1 || $y >= $netbar_sidebar_mouse_height;
        return matrix_menu_change_page(int($button) == 64 ? -1 : 1) if $matrix_menu;
        return netbar_command_inbox(int($button) == 64 ? 'prev' : 'more') if $matrix_inbox;
        if ($netbar_sidebar_view_capacity < 3 && $netbar_sidebar_view_total > $netbar_sidebar_view_capacity) {
            netbar_sidebar_scroll_rows(int($button) == 64 ? -1 : 1);
            return;
        }
        return if $y == $netbar_sidebar_mouse_height - 1;
        my $row = $netbar_sidebar_mouse_rows[$y];
        if ($row && defined($row->{pm_network})) {
            matrix_pm_scroll_network($row->{pm_network}, int($button) == 64 ? -1 : 1);
            return;
        }
        if ($row && ($row->{mouse_kind} // '') eq 'overflow') {
            netbar_sidebar_scroll_rows(int($button) == 64 ? -1 : 1);
            return;
        }
        int($button) == 64
            ? netbar_command_nav_up()
            : netbar_command_nav_down();
        return;
    }

    # A left drag swaps two channel windows; other moved clicks are ignored.
    return unless defined($button) && int($button) == 3;
    return unless defined($old_button)
        && (int($old_button) == 0 || int($old_button) == 2);

    my $hitbox = netbar_mouse_hitbox_at($x, $y);
    return unless $hitbox;
    if (int($x) != int($old_x) || int($y) != int($old_y)) {
        netbar_mouse_drop_channel($drag, $hitbox) if int($old_button) == 0;
        return;
    }

    # An incoming PM may reorder the list between press and release. Cancel
    # that click rather than opening/closing a different conversation.
    return unless matrix_click_same_target($pressed, $hitbox);
    # A double click on a choice must not also select/close a channel
    # appearing underneath it after the menu has closed.
    my $prior = $matrix_menu_last_click;
    undef $matrix_menu_last_click;
    if ($prior && (!$matrix_menu || $matrix_menu->{id} eq 'guard' || $matrix_menu->{id} eq 'profiles'
            || $matrix_menu->{id} eq 'logs' || matrix_menu_group($matrix_menu->{id}))
            && $prior->[0] == $x && $prior->[1] == $y
            && $prior->[2] == $old_button && time() < $prior->[3]) {
        $matrix_menu_last_click = $prior if $matrix_menu;
        return;
    }
    if (($hitbox->{type} eq 'MATRIX_MENU' && $matrix_menu)
            || ($hitbox->{type} eq 'NICK_MENU' && $matrix_nick_menu)) {
        $matrix_menu_last_click = [$x,$y,$old_button,time()+0.38];
    }
    if ($hitbox->{type} eq 'CHANNEL' && $hitbox->{action} ne 'row') {
        return unless int($old_button) == 0;
        return matrix_channel_control_click($hitbox, $x, $y);
    }

    if (int($old_button) == 0 && $hitbox->{type} =~ /\A(?:CHAT_NICK|NICK_USER)\z/) {
        my $now = time();
        my $key = join("\0", map { $hitbox->{$_} // '' }
            qw(type connection name chat_key network item_id));
        if ($chat_click && $chat_click->{key} eq $key
                && $now >= $chat_click->{time} && $now - $chat_click->{time} <= 0.5) {
            return nicklist_action($hitbox,'query') if $hitbox->{type} eq 'NICK_USER';
            return netbar_mouse_chat_open_query($hitbox);
        }
        $netbar_mouse_chat_click = { key=>$key, time=>$now,
            member=>$hitbox->{item_id} // $hitbox->{chat_key} };
        return;
    }
    if (int($old_button) == 0) {
        netbar_mouse_left_click($hitbox);
    }
    else {
        netbar_mouse_right_click($hitbox);
    }
}

sub netbar_mouse_key_value {
    my ($key) = @_;

    return int($key) if defined($key) && $key =~ /^-?\d+$/;
    return ord(substr($key, 0, 1)) if defined($key) && length($key);
    return undef;
}

sub netbar_mouse_finish_capture {
    $netbar_mouse_status = -1;
    $netbar_mouse_sgr_status = -1;
    $netbar_mouse_sgr_buffer = '';
    if ($netbar_mouse_timeout_tag) {
        Irssi::timeout_remove($netbar_mouse_timeout_tag);
        $netbar_mouse_timeout_tag = undef;
    }
}

sub netbar_mouse_handle_sgr_key {
    my ($value) = @_;
    return 0 unless defined $value;

    my $char = chr($value & 0xff);
    if ($char =~ /[0-9;]/) {
        # A valid sequence is short. Bound the buffer so malformed terminal data
        # cannot keep the GUI key hook in capture mode indefinitely.
        if (length($netbar_mouse_sgr_buffer) >= 63) {
            netbar_mouse_finish_capture();
            undef $netbar_mouse_drag;
            undef $netbar_mouse_chat_click;
            @netbar_mouse_sgr_press = ();
            $netbar_mouse_sgr_press_time = 0;
            return 0;
        }
        $netbar_mouse_sgr_buffer .= $char;
        netbar_mouse_arm_capture_timeout();
        return 1;
    }

    if ($char ne 'M' && $char ne 'm') {
        netbar_mouse_finish_capture();
        undef $netbar_mouse_drag;
        undef $netbar_mouse_chat_click;
        @netbar_mouse_sgr_press = ();
        $netbar_mouse_sgr_press_time = 0;
        return 0;
    }

    my $payload = $netbar_mouse_sgr_buffer;
    netbar_mouse_finish_capture();

    unless ($payload =~ /\A(\d+);(\d+);(\d+)\z/) {
        undef $netbar_mouse_drag;
        undef $netbar_mouse_chat_click;
        @netbar_mouse_sgr_press = ();
        return 0;
    }
    my ($encoded_button, $x, $y) = (int($1), int($2) - 1, int($3) - 1);
    if ($x < 0 || $y < 0) {
        undef $netbar_mouse_chat_click;
        return 0;
    }

    my $button = $encoded_button & 3;
    my $has_modifiers = $encoded_button & 28; # Shift/Alt/Ctrl
    my $is_motion = $encoded_button & 32;
    my $is_wheel  = $encoded_button & 64;

    if ($char eq 'M') {
        if (!$has_modifiers && !$is_motion && $is_wheel
            && ($button == 0 || $button == 1)) {
            netbar_mouse_event(64 + $button, $x, $y, -1, $x, $y);
            @netbar_mouse_sgr_press = ();
            $netbar_mouse_sgr_press_time = 0;
            return 1;
        }
        if (!$has_modifiers && !$is_motion && !$is_wheel
            && ($button == 0 || $button == 2)) {
            @netbar_mouse_sgr_press = ($button, $x, $y);
            $netbar_mouse_sgr_press_time = time();
            netbar_mouse_begin_drag($button, $x, $y);
        }
        elsif (!$has_modifiers && $is_motion && !$is_wheel && $button == 0) {
            # Motion reports from terminals with button tracking do not replace
            # the original press or its channel identity.
            return 1;
        }
        else {
            undef $netbar_mouse_drag;
            undef $netbar_mouse_chat_click;
            @netbar_mouse_sgr_press = ();
            $netbar_mouse_sgr_press_time = 0;
        }
        return 1;
    }

    # SGR reports release with a lower-case m and keeps the original button
    # number. Require an unmodified, recent press/release pair,
    # matching the VT200 path and preventing a stale press from firing later.
    if (@netbar_mouse_sgr_press == 3) {
        my ($old_button, $old_x, $old_y) = @netbar_mouse_sgr_press;
        my $press_age = $netbar_mouse_sgr_press_time > 0
            ? time() - $netbar_mouse_sgr_press_time
            : 999;
        @netbar_mouse_sgr_press = ();
        $netbar_mouse_sgr_press_time = 0;
        if (!$has_modifiers
            && ($button == 0 || $button == 2)
            && $button == $old_button
            && !$is_motion && !$is_wheel
            && $press_age >= 0 && $press_age <= 15.0) {
            netbar_mouse_event(3, $x, $y, $old_button, $old_x, $old_y);
        }
        else {
            undef $netbar_mouse_chat_click;
        }
    }
    else {
        undef $netbar_mouse_chat_click;
    }
    undef $netbar_mouse_drag;
    return 1;
}

sub netbar_mouse_key_hook {
    my ($key) = @_;
    return if $netbar_mouse_status == -1 && $netbar_mouse_sgr_status == -1;

    my $value = netbar_mouse_key_value($key);
    if (!defined $value) {
        netbar_mouse_finish_capture();
        undef $netbar_mouse_drag;
        undef $netbar_mouse_chat_click;
        @netbar_mouse_sgr_press = ();
        $netbar_mouse_sgr_press_time = 0;
        Irssi::signal_stop();
        return;
    }

    if ($netbar_mouse_sgr_status != -1) {
        netbar_mouse_handle_sgr_key($value);
        # A slash is never SGR data. Preserve it for Irssi's command parser
        # even if it arrives before the capture deadline.
        return if $value == ord('/');
        Irssi::signal_stop();
        return;
    }

    if ($netbar_mouse_status == 0) {
        @netbar_mouse_previous = @netbar_mouse_combo;
    }

    $netbar_mouse_combo[$netbar_mouse_status] = $value - 32;
    $netbar_mouse_status++;

    if ($netbar_mouse_status == 3) {
        # Depending on the outer terminfo, GNU Screen translates the mouse
        # introducer from CSI < to CSI M while retaining SGR decimal fields.
        # The first three bytes distinguish these fields from a VT200 press,
        # release or wheel. Consume the whole SGR packet, including M/m.
        if (netbar_matrix_in_screen() && $netbar_mouse_combo[0] >= 16
                && $netbar_mouse_combo[0] <= 25) {
            my $prefix = join('', map { chr(($_ + 32) & 255) } @netbar_mouse_combo);
            if ($prefix =~ /\A(?:[0-9];[0-9]|[0-9]{2};|[0-9]{3})\z/) {
                $netbar_mouse_status = -1;
                $netbar_mouse_sgr_status = 0;
                $netbar_mouse_sgr_buffer = $prefix;
                netbar_mouse_arm_capture_timeout();
                Irssi::signal_stop();
                return;
            }
        }
        netbar_mouse_finish_capture();

        # Convert XTerm's one-based screen coordinates to zero-based values.
        $netbar_mouse_combo[1]--;
        $netbar_mouse_combo[2]--;

        if ($netbar_mouse_combo[0] == 0 || $netbar_mouse_combo[0] == 2) {
            $netbar_mouse_vt_pressed_at = time();
            netbar_mouse_begin_drag(@netbar_mouse_combo[0 .. 2]);
        }
        else {
            my $age = time() - $netbar_mouse_vt_pressed_at;
            $netbar_mouse_vt_pressed_at = 0;
            if ($netbar_mouse_combo[0] == 3 && ($age < 0 || $age > 15)) {
                undef $netbar_mouse_press_target;
                undef $netbar_mouse_drag;
                Irssi::signal_stop();
                return;
            }
            # Includes the existing VT200 wheel navigation (64/65).
            netbar_mouse_event(
                @netbar_mouse_combo[0 .. 2],
                @netbar_mouse_previous[0 .. 2],
            );
        }
    }

    Irssi::signal_stop();
}

sub netbar_mouse_resize_settle {
    undef $netbar_mouse_resize_tag;
    netbar_mouse_update_terminal_size();

    # Width determines the sidebar rows and every x hitbox. A resize must
    # therefore rebuild both visible rows and their click ranges.
    $force_layout = 1;
    netbar_schedule_refresh();
    netbar_mouse_tracking_rearm();
    matrix_defer_paint('cursor',1) if $matrix_privacy && !$matrix_unloading;
}

# A resize or reattach invalidates pending clicks in the old coordinate space.
sub netbar_mouse_reset_gesture {
    undef $matrix_last_pin;
    netbar_mouse_finish_capture();
    $netbar_mouse_vt_pressed_at = 0;
    @netbar_mouse_sgr_press = ();
    $netbar_mouse_sgr_press_time = 0;
    @netbar_mouse_previous = (3, 0, 0);
    @netbar_mouse_combo = (3, 0, 0);
    $netbar_mouse_pending_close_key = '';
    $netbar_mouse_pending_close_until = 0;
    undef $netbar_mouse_chat_click;
    undef $netbar_mouse_press_target;
    $netbar_matrix_cursor_last_state = '';
    undef $netbar_mouse_drag;
}

sub netbar_mouse_terminal_resized {
    netbar_mouse_reset_gesture();
    matrix_defer_paint('cursor',1) if $matrix_privacy && !$matrix_unloading;
    netbar_mouse_update_terminal_size();
    netbar_matrix_cancel() if $netbar_matrix_running;
    $force_layout = 1;
    netbar_schedule_refresh();

    Irssi::timeout_remove($netbar_mouse_resize_tag)
        if defined $netbar_mouse_resize_tag;
    $netbar_mouse_resize_tag = Irssi::timeout_add_once(
        180,
        'netbar_mouse_resize_settle',
        0,
    );
}

sub netbar_mouse_install {
    return if $netbar_mouse_installed;

    local $matrix_writing_bind = 1;
    $netbar_mouse_binding_conflict = matrix_saved_external_mouse_binding_present() ? 1 : 0;

    Irssi::command_bind('matrixmousexterm', \&netbar_mouse_command_xterm);
    Irssi::command_bind('matrixmousesgr',   \&netbar_mouse_command_sgr);

    # Never steal a pre-existing raw mouse binding from another script. MATRIX's
    # sidebar still tracks terminal resizes, but mouse clicks stay with the
    # existing owner until MATRIX is reloaded after that conflict is removed.
    if (!$netbar_mouse_binding_conflict) {
        Irssi::command('^bind meta-[M command MATRIXMOUSEXTERM');
        Irssi::command('^bind meta-[< command MATRIXMOUSESGR');
        $matrix_mouse_raw_bindings_installed = 1;
        Irssi::signal_add_first('gui key pressed', \&netbar_mouse_key_hook);
    }
    Irssi::signal_add_last('terminal resized', \&netbar_mouse_terminal_resized);

    $netbar_mouse_installed = 1;
    netbar_mouse_update_terminal_size();
    netbar_mouse_apply_setting() unless $netbar_mouse_binding_conflict;
}

sub netbar_mouse_uninstall {
    undef $netbar_mouse_drag;
    netbar_mouse_tracking_disable();

    if ($netbar_mouse_timeout_tag) {
        Irssi::timeout_remove($netbar_mouse_timeout_tag);
        $netbar_mouse_timeout_tag = undef;
    }
    if ($netbar_mouse_resize_tag) {
        Irssi::timeout_remove($netbar_mouse_resize_tag);
        $netbar_mouse_resize_tag = undef;
    }

    if ($netbar_mouse_installed) {
        Irssi::signal_remove('gui key pressed', \&netbar_mouse_key_hook)
            unless $netbar_mouse_binding_conflict;
        Irssi::signal_remove('terminal resized', \&netbar_mouse_terminal_resized);
        Irssi::command_unbind('matrixmousexterm', \&netbar_mouse_command_xterm);
        Irssi::command_unbind('matrixmousesgr',   \&netbar_mouse_command_sgr);
    }

    $netbar_mouse_installed = 0;
    $netbar_mouse_status = -1;
    $netbar_mouse_sgr_status = -1;
    $netbar_mouse_sgr_buffer = '';
    @netbar_mouse_sgr_press = ();
    $netbar_mouse_sgr_press_time = 0;
    $netbar_mouse_layout_width = 0;
    $netbar_mouse_layout_height = 0;
    $netbar_mouse_binding_conflict = 0;
}

sub netbar_command_mouse {
    my ($data) = @_;
    $data //= '';
    $data =~ s/^\s+|\s+$//g;

    if ($data eq '' || lc($data) eq 'status') {
        my $state = Irssi::settings_get_bool('matrix_mouse_enabled')
            ? 'ON' : 'OFF';
        my $offset = Irssi::settings_get_int('matrix_mouse_offset');
        my $protocol = netbar_mouse_protocol();
        Irssi::print(
            'MATRIX mouse: ' . $state
            . ', mode=' . $protocol
            . ', offset=' . $offset
            . ', terminal=' . ($netbar_mouse_screen_width || '?')
            . 'x' . ($netbar_mouse_screen_height || '?')
            . ', layout=' . ($netbar_mouse_layout_width || '?')
            . 'x' . ($netbar_mouse_layout_height || '?')
            . ($netbar_mouse_binding_conflict ? ', conflict=external-mouse-binding' : '')
            . '. Click a channel to open it. Click P/M/H to toggle pin/mute/hide. Public author or SCREEN nicklist: double left-click for PM, right-click for actions. Left drag=swap channels within same network, right click on a channel=/wc.'
        );
        return;
    }

    if (lc($data) eq 'on') {
        if ($netbar_mouse_binding_conflict) {
            Irssi::print('MATRIX mouse: external meta-[M/meta-[< binding detected; mouse takeover is disabled until the conflict is removed and MATRIX is reloaded.', Irssi::MSGLEVEL_CLIENTNOTICE());
            return;
        }
        matrix_setting_bool('matrix_mouse_enabled', 1);
        netbar_mouse_tracking_enable();
        Irssi::print('MATRIX mouse: enabled.');
        return;
    }

    if (lc($data) eq 'off') {
        matrix_setting_bool('matrix_mouse_enabled', 0);
        netbar_mouse_tracking_disable();
        Irssi::print('MATRIX mouse: disabled.');
        return;
    }


    if (lc($data) eq 'precise') {
        if (Irssi::settings_get_bool('matrix_mouse_enabled')) {
            netbar_mouse_tracking_disable();
            netbar_mouse_tracking_enable();
        }
        Irssi::print('MATRIX mouse: mode=precise (SGR 1006 + VT200 fallback, press+release validation).');
        return;
    }

    if (lc($data) eq 'links') {
        # Compatibility with 4.3.1: X10 was unreliable and is intentionally
        # mapped back to the working precise mode.
        if (Irssi::settings_get_bool('matrix_mouse_enabled')) {
            netbar_mouse_tracking_disable();
            netbar_mouse_tracking_enable();
        }
        Irssi::print('MATRIX mouse: links mode was retired; restored mode=precise.');
        return;
    }

    if ($data =~ /^offset\s+(\d+)$/i) {
        my $offset = int($1);
        if ($offset > 20) {
            Irssi::print('MATRIX mouse: offset must be between 0 and 20.');
            return;
        }
        matrix_setting_int('matrix_mouse_offset', $offset);
        Irssi::print('MATRIX mouse: offset set to ' . $offset . ' (2 = no row correction).');
        return;
    }

    Irssi::print('Usage: /matrixmouse [on|off|status|precise|offset N]');
}

sub netbar_refresh_after_native_ctrl_x {
    netbar_remember_active_item();
    netbar_clear_current_channel_activity();
    netbar_clear_status_attention() if netbar_status_window_is_active();
    netbar_schedule_refresh();
}

sub netbar_command_next_network {
    my ($data, $server, $witem) = @_;

    my $window = Irssi::active_win();
    if (!$window) {
        Irssi::command('^window item next');
        return;
    }

    # The bindable Irssi action next_window_item has special handling for an
    # empty Status window, but the textual /WINDOW ITEM NEXT command does not.
    # Cycle the selected network explicitly so Ctrl-X works in Status 1 too.
    if (defined($window->{refnum}) && int($window->{refnum}) == 1) {
        my @networks = netbar_connected_networks();
        if (@networks >= 2) {
            my $active_server = $window->{active_server}
                || eval { Irssi::active_server() };
            my $current_network = netbar_network_name_for_server($active_server);
            my $current_index = -1;

            for my $index (0 .. $#networks) {
                if (length($current_network)
                    && lc($networks[$index]) eq lc($current_network)) {
                    $current_index = $index;
                    last;
                }
            }

            my $target_index = $current_index >= 0
                ? ($current_index + 1) % scalar(@networks)
                : 0;
            my $target_network = $networks[$target_index];

            if (netbar_focus_network_status($target_network)) {
                netbar_refresh_after_native_ctrl_x();
                return;
            }
        }

        # With only one connected network there is nothing to cycle. Keep a
        # harmless native fallback instead of leaving the key unhandled.
        Irssi::command('^window item next');
        netbar_refresh_after_native_ctrl_x();
        return;
    }

    my $active_item = $window->{active};
    my $active_kind = netbar_item_kind($active_item);
    if (!length($active_kind) || !$active_item->{server}) {
        Irssi::command('^window item next');
        netbar_refresh_after_native_ctrl_x();
        return;
    }

    netbar_remember_active_item();

    my @networks = netbar_connected_networks();
    if (@networks < 2) {
        Irssi::command('^window item next');
        netbar_refresh_after_native_ctrl_x();
        return;
    }

    my $current_network = netbar_network_name_for_server($active_item->{server});
    my $current_index = -1;
    for my $index (0 .. $#networks) {
        if (lc($networks[$index]) eq lc($current_network)) {
            $current_index = $index;
            last;
        }
    }

    # Try every other connected network in configured order. Prefer its last
    # viewed channel/QUERY, then its remembered/first channel, then first QUERY.
    for my $step (1 .. $#networks) {
        my $index = ($current_index + $step) % scalar(@networks);
        my $target_network = $networks[$index];
        next if lc($target_network) eq lc($current_network);

        my $target = netbar_resolve_remembered_item($target_network)
            || netbar_fallback_item_for_network($target_network);
        return if $target && netbar_focus_item($target);

        # A connected network without channels/queries is still reachable via
        # Status window 1, with that server selected.
        return if netbar_focus_network_status($target_network);
    }

    # Defensive fallback: never leave Ctrl-X dead if all target lookups failed.
    Irssi::command('^window item next');
    netbar_refresh_after_native_ctrl_x();
}

# Build the same one-column channel order rendered in the sidebar. Navigation
# and drawing therefore always use identical geometry.
sub netbar_navigation_grid {
    my @networks = netbar_connected_networks();
    return [] unless @networks;

    my @network_data;
    my $refnum_width = 2;

    for my $network (@networks) {
        my @channels = netbar_channel_entries_for_network($network);
        my @queries = defined(&pmu_navigation_entries_for_network)
            ? pmu_navigation_entries_for_network($network)
            : ();
        for my $entry (@channels) {
            my $digits = length('' . int($entry->{refnum}));
            $refnum_width = $digits if $digits > $refnum_width;
        }

        push @network_data, {
            network  => $network,
            channels => \@channels,
            queries  => \@queries,
        };
    }

    for my $data (@network_data) {
        $data->{display} = [ map {
            netbar_channel_display_data($_, undef, $refnum_width)
        } @{ $data->{channels} } ];
    }

    my $columns = 1;
    $_->{columns} = $columns for @network_data;

    return \@network_data;
}

sub netbar_navigation_network_index {
    my ($network_data_ref, $network) = @_;
    return -1 unless defined($network) && length($network);

    for my $index (0 .. $#$network_data_ref) {
        my $candidate = $network_data_ref->[$index]->{network} // '';
        return $index if length($candidate)
            && lc($candidate) eq lc($network);
    }
    return -1;
}

sub netbar_navigation_channel_index {
    my ($entries_ref, $item) = @_;
    return undef unless $item && $item->{server}
        && defined($item->{name}) && length($item->{name});

    my $tag = netbar_server_tag($item->{server});
    for my $index (0 .. $#$entries_ref) {
        my $entry = $entries_ref->[$index];
        next unless $entry && $entry->{server};
        next unless netbar_server_tag($entry->{server}) eq $tag;
        return $index if matrix_irc_casefold($item->{server}, $entry->{name}) eq matrix_irc_casefold($item->{server}, $item->{name});
    }
    return undef;
}

sub netbar_navigation_query_index {
    my ($entries_ref, $item) = @_;
    return undef unless $item && $item->{server}
        && defined($item->{name}) && length($item->{name});

    my $tag = netbar_server_tag($item->{server});
    for my $index (0 .. $#$entries_ref) {
        my $entry = $entries_ref->[$index];
        next unless $entry;
        next unless lc($entry->{tag} // '') eq lc($tag);
        return $index if matrix_irc_casefold($item->{server}, $entry->{nick}) eq matrix_irc_casefold($item->{server}, $item->{name});
    }
    return undef;
}

sub netbar_navigation_context {
    my ($network_data_ref) = @_;
    my $window = Irssi::active_win();
    return undef unless $window;

    my $item = $window->{active};
    my $kind = netbar_item_kind($item);
    my $server = $item && $item->{server} ? $item->{server} : undef;
    $server = $window->{active_server}
        if !$server && $window->{active_server};
    $server = eval { Irssi::active_server() }
        if !$server;

    my $network = netbar_network_name_for_server($server);
    my $network_index = netbar_navigation_network_index(
        $network_data_ref,
        $network,
    );
    return undef if $network_index < 0;

    my $channel_index;
    if ($kind eq 'CHANNEL') {
        $channel_index = netbar_navigation_channel_index(
            $network_data_ref->[$network_index]->{channels},
            $item,
        );
    }

    my $query_index;
    if ($kind eq 'QUERY') {
        $query_index = netbar_navigation_query_index(
            $network_data_ref->[$network_index]->{queries} || [],
            $item,
        );
    }

    return {
        window         => $window,
        item           => $item,
        kind           => $kind,
        network        => $network,
        network_index  => $network_index,
        channel_index  => $channel_index,
        query_index    => $query_index,
        status         => (
            defined($window->{refnum}) && int($window->{refnum}) == 1
        ) ? 1 : 0,
    };
}

sub netbar_navigation_focus_entry {
    my ($entry) = @_;
    return 0 unless $entry && $entry->{channel};
    return netbar_focus_item($entry->{channel});
}

sub netbar_navigation_focus_query_entry {
    my ($entry) = @_;
    return 0 unless $entry && $entry->{query};
    my $query = $entry->{query};
    matrix_sidebar_pm_reveal_query_entry($entry)
        if defined &matrix_sidebar_pm_reveal_query_entry;
    return netbar_focus_item($query);
}

# Alt-Left / Alt-Right are dedicated exclusively to every live PM conversation
# across all connected networks. They follow stable network/refnum order and
# wrap at both ends; they do not depend on the native Act item's current width.
sub netbar_navigate_horizontal {
    my ($direction) = @_;
    $direction = $direction < 0 ? -1 : 1;

    my $activity = matrix_sidebar_activity_data();
    my @queries = grep {
        $_ && ($_->{type} // '') eq 'QUERY'
            && $_->{source_entry} && $_->{source_entry}->{query}
    } @{ $activity->{all} || [] };
    my $count = scalar @queries;
    return unless $count;

    my $window = Irssi::active_win();
    my $active_item = $window ? $window->{active} : undef;
    my $active_kind = netbar_item_kind($active_item);
    my $active_tag = $active_item && $active_item->{server}
        ? lc(netbar_server_tag($active_item->{server}))
        : '';
    my $active_name = $active_item && defined($active_item->{name})
        ? matrix_irc_casefold($active_item->{server}, $active_item->{name})
        : '';

    my $current_index;
    if ($active_kind eq 'QUERY' && length($active_tag) && length($active_name)) {
        for my $index (0 .. $#queries) {
            my $candidate = $queries[$index];
            if (lc($candidate->{tag} // '') eq $active_tag
                && matrix_tag_casefold($candidate->{tag}, $candidate->{name}) eq $active_name) {
                $current_index = $index;
                last;
            }
        }
    }

    my $target;
    if (defined $current_index) {
        $target = ($current_index + $direction + $count) % $count;
    }
    else {
        $target = $direction < 0 ? $count - 1 : 0;
    }

    netbar_navigation_focus_query_entry($queries[$target]->{source_entry});
}

# Alt-Up / Alt-Down follow the visual channel columns. Inside one network they
# move between wrapped channel rows. At the top/bottom edge they enter the
# preceding/following network and keep the same column whenever possible.
# In Status window 1 they move only between network headers.
sub netbar_navigate_vertical {
    my ($direction) = @_;
    $direction = $direction < 0 ? -1 : 1;

    my $network_data_ref = netbar_navigation_grid();
    my $network_count = scalar @$network_data_ref;
    return unless $network_count;

    my $context = netbar_navigation_context($network_data_ref);
    return unless $context;

    my $network_index = $context->{network_index};
    my $current_data = $network_data_ref->[$network_index];
    my $columns = int($current_data->{columns} || 1);
    $columns = 1 if $columns < 1;

    if ($context->{status}) {
        return if $network_count < 2;
        my $target_network_index = (
            $network_index + $direction + $network_count
        ) % $network_count;
        netbar_focus_network_status(
            $network_data_ref->[$target_network_index]->{network},
        );
        netbar_refresh_after_native_ctrl_x();
        return;
    }

    if ($context->{kind} eq 'QUERY') {
        # Horizontal arrows own PM navigation. From QUERY, vertical arrows
        # return to the remembered channel of this network (or its nearest
        # visual edge) instead of duplicating the PM cycle.
        my $entries = $current_data->{channels} || [];
        my $count = scalar @$entries;
        return unless $count;

        my $selected = netbar_selected_entry_for_network(
            $current_data->{network},
            $entries,
        );
        my $selected_index = netbar_navigation_channel_index(
            $entries,
            $selected ? $selected->{channel} : undef,
        );
        my $target = defined($selected_index)
            ? $selected_index
            : ($direction < 0 ? $count - 1 : 0);
        netbar_navigation_focus_entry($entries->[$target]);
        return;
    }

    my $entries = $current_data->{channels};
    my $count = scalar @$entries;
    my $current_index = $context->{channel_index};

    my $column = 0;
    my $row;
    if (defined($current_index)) {
        ($row, $column) = netbar_grid_position_for_index($current_index, $columns);
    }
    elsif ($count) {
        my $selected = netbar_selected_entry_for_network(
            $current_data->{network},
            $entries,
        );
        my $selected_index = netbar_navigation_channel_index(
            $entries,
            $selected ? $selected->{channel} : undef,
        );
        if (defined $selected_index) {
            (undef, $column) = netbar_grid_position_for_index($selected_index, $columns);
        }
    }

    # Follow the actual visual row above/below. In COMPACT this means 1->2->3
    # vertically inside a column, then 10->11->12 in the next three-row block.
    if ($context->{kind} eq 'CHANNEL' && defined($current_index) && defined($row)) {
        my $inside_target = netbar_grid_index_for_position(
            $row + $direction,
            $column,
            $columns,
            $count,
        );
        if (defined $inside_target) {
            netbar_navigation_focus_entry($entries->[$inside_target]);
            return;
        }
    }

    # With one network, wrap to the opposite visual edge of the same column.
    if ($network_count == 1) {
        return unless $count > 1;
        my $target_index = netbar_grid_edge_index_for_column(
            $count,
            $columns,
            $column,
            $direction,
        );
        return if !defined($target_index)
            || (defined($current_index) && $target_index == $current_index);
        netbar_navigation_focus_entry($entries->[$target_index]);
        return;
    }

    my $target_network_index = (
        $network_index + $direction + $network_count
    ) % $network_count;
    my $target_data = $network_data_ref->[$target_network_index];
    my $target_entries = $target_data->{channels};
    my $target_count = scalar @$target_entries;
    my $target_columns = int($target_data->{columns} || 1);
    $target_columns = 1 if $target_columns < 1;

    my $target_column = int($column * $target_columns / $columns);
    $target_column = $target_columns - 1 if $target_column >= $target_columns;
    $target_column = 0 if $target_column < 0;

    if (!$target_count) {
        netbar_focus_network_status($target_data->{network});
        netbar_refresh_after_native_ctrl_x();
        return;
    }

    my $target_index = netbar_grid_edge_index_for_column(
        $target_count,
        $target_columns,
        $target_column,
        $direction,
    );
    netbar_navigation_focus_entry($target_entries->[$target_index])
        if defined $target_index;
}

sub netbar_command_nav_left  { netbar_navigate_horizontal(-1); }
sub netbar_command_nav_right { netbar_navigate_horizontal(1); }
sub netbar_command_nav_up    { netbar_navigate_vertical(-1); }
sub netbar_command_nav_down  { netbar_navigate_vertical(1); }

sub netbar_install_navigation_bindings {
    local $matrix_writing_bind = 1;
    # Irssi expands mleft etc. to both CSI 1;3 and the Meta+arrow
    # sequences. Registering the same CSI bytes again creates duplicate
    # entries on every rebuild of the native key table.
    for my $pair (['mleft','D','LEFT'], ['mright','C','RIGHT'],
                  ['mup','A','UP'], ['mdown','B','DOWN']) {
        my ($symbol, $suffix, $direction) = @$pair;
        my $literal = 'meta-[1;3' . $suffix;
        # Retire stale Matrix commands only. Leave user CSI bindings alone
        # throughout /SAVE, /RELOAD and /UNLOAD, including mid-session edits.
        if (!$matrix_user_bound{$literal}
            && matrix_saved_binding_is_our_navigation_command($matrix_saved_key_bindings{$literal})) {
            Irssi::command('^bind -reset ' . $literal);
            delete $matrix_saved_key_bindings{$literal};
        }
        next if $matrix_user_bound{$symbol};
        Irssi::command('^bind ' . $symbol . ' command MATRIXNAV' . $direction);
    }
}

# Selecting the current window again emits no window-changed signal.
# Exclude the sidebar's temporary switches and non-navigation subcommands.
sub netbar_window_selection {
    my ($data) = @_;
    return if $netbar_sidebar_layout_guard;
    pmu_cancel_pending_focus() if ($data // '') =~ /^\s*(?:\d+|goto|next|prev|first|last)(?:\s|$)/i;
}

sub netbar_signal_window_focus_changed {
    undef $netbar_mouse_chat_click;
    my ($signal_window, $previous_window) = @_;
    return if $netbar_sidebar_layout_guard;

    my $active = Irssi::active_win();
    if ($active && netbar_sidebar_is_window($active)) {
        netbar_sidebar_schedule_focus_restore();
        return;
    }
    netbar_matrix_focus_changed($active);
    # Ignore technical focus changes inside the layout guard above.
    pmu_drop_stale_focus(0);
    # Status window 1 is shared. Make its server follow the network of the
    # content window which the user has just left.
    if (!$netbar_selecting_status && $active && int($active->{refnum} // 0) == 1
        && $previous_window && int($previous_window->{refnum} // 0) != 1
        && !netbar_sidebar_is_window($previous_window)) {
        my $previous_item = $previous_window->{active};
        if ($previous_item && $previous_item->{server}) {
            my $wanted_tag = netbar_server_tag($previous_item->{server});
            my $selected = $active->{active_server} || eval { Irssi::active_server() };
            my $selected_tag = netbar_server_tag($selected);
            Irssi::command('^window server ' . $wanted_tag)
                if length($wanted_tag) && $wanted_tag ne $selected_tag;
        }
    }

    if ($active && defined($active->{refnum})) {
        $netbar_sidebar_last_content_refnum = int($active->{refnum});
    }

    netbar_remember_active_item();
    netbar_clear_current_channel_activity();
    netbar_clear_status_attention() if !$netbar_selecting_status && netbar_status_window_is_active();
    netbar_schedule_refresh();
}

# Native /WINDOW SERVER and Ctrl-X can change the selected tag without
# changing the window. Only acknowledge the selected tag at the live edge.
sub netbar_status_server_changed {
    my ($win) = @_;
    return if $netbar_sidebar_layout_guard || $matrix_unloading;
    return unless $win && ($win->{refnum} // 0) == 1 && netbar_status_window_is_active();
    # A tag change inside the shared window must also update the footer.
    matrix_redraw_prompt_context();
    return if $netbar_selecting_status;
    netbar_clear_status_attention();
    netbar_schedule_refresh();
}
sub netbar_status_page_scrolled {
    return if $netbar_selecting_status || $matrix_unloading;
    netbar_clear_status_attention() if netbar_status_window_is_active();
}

sub netbar_signal_query_nick_changed {
    my ($server, $new_nick, $old_nick, $address) = @_;
    return unless $server && defined($new_nick) && defined($old_nick);
    my $tag = netbar_server_tag($server);
    my $changed = 0;

    for my $entry (values %last_item_by_network) {
        next unless $entry && ($entry->{kind} || '') eq 'QUERY';
        next unless lc($entry->{tag} || '') eq lc($tag);
        next unless matrix_irc_casefold($server, $entry->{name}) eq matrix_irc_casefold($server, $old_nick);
        $entry->{name} = $new_nick;
        $changed = 1;
    }
    netbar_schedule_refresh() if $changed;
}

sub netbar_signal_query_destroyed {
    my ($query) = @_;
    return unless $query && $query->{server} && defined($query->{name});
    my $tag = netbar_server_tag($query->{server});
    my $changed = 0;

    for my $key (keys %last_item_by_network) {
        my $entry = $last_item_by_network{$key};
        next unless $entry && ($entry->{kind} || '') eq 'QUERY';
        next unless lc($entry->{tag} || '') eq lc($tag);
        next unless matrix_irc_casefold($query->{server}, $entry->{name}) eq matrix_irc_casefold($query->{server}, $query->{name});
        delete $last_item_by_network{$key};
        $changed = 1;
    }
    netbar_schedule_refresh() if $changed;
}

sub netbar_signal_channel_ready {
    my ($channel) = @_;
    netbar_clear_channel_activity($channel);
    netbar_schedule_refresh();

    if ($channel) {
        netbar_sidebar_disable_autostick();
        netbar_sidebar_schedule_normalise();
    }

    if ($channel && $channel->{server}) {
        netbar_oper_schedule_for_server($channel->{server}, 3000);
    }
}

sub netbar_signal_channel_gone {
    undef $netbar_mouse_drag;
    my ($channel) = @_;
    netbar_clear_channel_activity($channel);
    if ($channel && $channel->{server}) {
        $netbar_sidebar_recovery_network =
            netbar_network_name_for_server($channel->{server});
    }
    netbar_schedule_refresh();
}

sub netbar_connected_networks {
    my ($by_network) = @_;
    my %seen;

    for my $server (Irssi::servers()) {
        next unless $server && $server->{connected};
        my $network = netbar_network_name_for_server($server);
        $seen{$network} = 1 if length $network;
    }

    for my $channel (Irssi::channels()) {
        next unless $channel && $channel->{joined};
        my $network = netbar_network_name_for_server($channel->{server});
        next unless length $network;
        $seen{$network} = 1;
        push @{$by_network->{lc $network}}, $channel if $by_network;
    }

    return netbar_preferred_networks(keys %seen);
}

sub netbar_channel_entries_for_network {
    my ($wanted_network, $batch) = @_;
    my @entries;
    my $active_window = Irssi::active_win();

    for my $channel ($batch ? @$batch : Irssi::channels()) {
        next unless $channel && $channel->{joined};

        my $server = $channel->{server};
        next unless $server;

        my $network = netbar_network_name_for_server($server);
        next unless lc($network) eq lc($wanted_network);

        my $window = $channel->window();
        next unless $window;

        my $active = 0;
        if ($active_window && defined $active_window->{refnum}
            && defined $window->{refnum}
            && $active_window->{refnum} == $window->{refnum}) {
            $active = $channel->is_active() ? 1 : 0;
        }

        push @entries, {
            refnum     => int($window->{refnum}),
            name       => $channel->{name} // '',
            active     => $active,
            pinned     => %pinned_channels && $pinned_channels{netbar_channel_key($server, $channel->{name})} ? 1 : 0,
            channel    => $channel,
            server     => $server,
        };
    }

    @entries = sort {
        $b->{pinned} <=> $a->{pinned}
            || $a->{refnum} <=> $b->{refnum}
            || lc($a->{name}) cmp lc($b->{name})
    } @entries;

    return @entries;
}

sub netbar_selected_entry_for_network {
    my ($network, $entries_ref) = @_;
    my @entries = @{$entries_ref};
    return undef unless @entries;

    my ($active) = grep { $_->{active} } @entries;
    if ($active) {
        $last_channel_by_network{lc $network} = $active->{name};
        return $active;
    }

    my $last = $last_channel_by_network{lc $network} // '';
    if (length $last) {
        my ($remembered) = grep { matrix_irc_casefold($_->{server}, $_->{name}) eq matrix_irc_casefold($_->{server}, $last) } @entries;
        return $remembered if $remembered;
    }

    $last_channel_by_network{lc $network} = $entries[0]->{name};
    return $entries[0];
}

sub netbar_channel_mode_plain {
    my ($mode) = @_;
    # Irssi can append the channel key alongside other mode arguments.
    # Omit all arguments when +k is present to avoid guessing their order.
    return netbar_mode_plain($1) if defined($mode) && $mode =~ /^\s*([+-]?[A-Za-z]*k[A-Za-z]*)\s/;
    return netbar_mode_plain($mode);
}

sub netbar_mode_plain {
    my ($mode) = @_;
    $mode //= '';
    $mode =~ s/^\s+|\s+$//g;
    return '' unless length $mode;
    $mode = '+' . $mode unless $mode =~ /^[+-]/;
    return netbar_plain_dynamic_text($mode);
}

sub netbar_mode_formatted {
    my ($mode) = @_;
    $mode = netbar_mode_plain($mode);
    return '' unless length $mode;
    return '%K(%w' . netbar_format_dynamic_text($mode) . '%K)';
}


sub netbar_active_width {
    # Sidebar measuring/rendering supplies the exact width of the left pane.
    # Never replace it with the full PTY width or channel rows would wrap and
    # mouse hitboxes would no longer match the visible list.
    if (defined($netbar_width_override) && $netbar_width_override > 0) {
        return int($netbar_width_override);
    }

    # Irssi's cached window width can lag one resize event behind on some SSH
    # terminals. Refresh the real PTY geometry first and prefer it whenever it
    # is available; this prevents a row from wrapping into 2,2,1,1 while the
    # sidebar still believes the old, wider size is active.
    eval { netbar_mouse_update_terminal_size() }
        if defined &netbar_mouse_update_terminal_size;

    my $window = Irssi::active_win();
    my $width = 0;

    if ($netbar_mouse_screen_width >= 20) {
        $width = int($netbar_mouse_screen_width);
    }
    elsif ($window && defined($window->{width}) && $window->{width} =~ /^\d+$/) {
        $width = int($window->{width});
    }
    elsif (defined($ENV{COLUMNS}) && $ENV{COLUMNS} =~ /^\d+$/) {
        $width = int($ENV{COLUMNS});
    }

    # Safe fallback for builds which expose neither PTY nor GUI dimensions.
    $width = 160 if $width < 20;
    return $width;
}

sub netbar_oper_channel_has_other_oper {
    my ($channel, $server) = @_;
    return 0 unless Irssi::settings_get_bool('network_statusbars_oper_marker');
    return 0 unless $channel && $server;

    my $tag = netbar_server_tag($server);
    return 0 unless length $tag && ref($oper_nicks_by_tag{$tag}) eq 'HASH';

    my $operators = $oper_nicks_by_tag{$tag};
    return 0 unless %$operators;

    my $generation = $oper_membership_generation{$tag} || 1;
    my $cache_key = netbar_channel_key($server, $channel->{name} // '');
    if (length($cache_key)
        && ref($oper_channel_cache{$cache_key}) eq 'HASH'
        && int($oper_channel_cache{$cache_key}->{generation} // 0)
            == $generation) {
        return $oper_channel_cache{$cache_key}->{has_oper} ? 1 : 0;
    }

    my $own = matrix_irc_casefold($server, $server->{nick});
    my $has_oper = 0;
    # For ordinary ASCII names use Irssi's indexed membership lookup.
    # Special IRC folds and large WHO lists retain the full comparison.
    my $scan = keys(%$operators) > 64 || !$channel->can('nick_find')
        || grep { /[^a-z0-9_-]/ } keys %$operators;
    unless ($scan) {
        for my $wanted (keys %$operators) {
            next if $wanted eq $own;
            my $record = eval { $channel->nick_find($wanted) };
            if ($@) { $scan = 1; last; }
            next unless $record;
            my $nick = $record->{nick} // $record->{name} // '';
            if (matrix_irc_casefold($server,$nick) eq $wanted) {
                $has_oper = 1;
                last;
            }
            $scan = 1;
            last;
        }
    }
    if ($scan) {
        my @nicks = eval { $channel->nicks() };
        for my $record (@nicks) {
            next unless $record;
            my $nick = $record->{nick} // $record->{name} // '';
            next unless length $nick;
            my $fold = matrix_irc_casefold($server,$nick);
            next if length($own) && $fold eq $own;
            if ($operators->{$fold}) {
                $has_oper = 1;
                last;
            }
        }
    }

    if (length $cache_key) {
        $oper_channel_cache{$cache_key} = {
            generation => $generation,
            has_oper   => $has_oper,
        };
    }

    return $has_oper;
}

sub netbar_truncate_name {
    my ($name, $max_length) = @_;
    $name = netbar_plain_dynamic_text($name);
    return '' if $max_length <= 0;
    return $name if matrix_text_width($name) <= $max_length;
    return '~' if $max_length == 1;
    return matrix_text_truncate_cells($name, $max_length - 1) . '~';
}

sub netbar_channel_display_data {
    my ($entry, $max_item_width, $refnum_width) = @_;
    # Keep at least two number cells. Together with the dedicated marker cell
    # and one separator this aligns every slash/channel name, not the digits:
    #   >  2/#Siedlce
    #     19/#kawa
    #     11/#atw
    $refnum_width = 2 unless defined($refnum_width) && $refnum_width >= 2;

    my $active = $entry->{active} ? 1 : 0;
    my $activity_key = netbar_channel_key($entry->{server}, $entry->{name});
    my $is_muted = netbar_channel_is_muted($entry->{server}, $entry->{name});
    my $has_message_activity = length($activity_key) && $message_activity{$activity_key}
        ? 1 : 0;
    my $has_nick_attention = length($activity_key) && $nick_attention{$activity_key}
        ? 1 : 0;

    my $reading_live = !$matrix_mention_jump && $active && !matrix_window_scrolled(eval { $entry->{channel}->window() });
    if (($reading_live || $is_muted) && length $activity_key) {
        delete $message_activity{$activity_key};
        delete $nick_attention{$activity_key};
        delete $channel_unread_count{$activity_key};
        matrix_mentions_clear($activity_key);
        $has_message_activity = 0;
        $has_nick_attention = 0;
    }

    # The marker column is now reserved only for the active-channel arrow.
    # Only an own-nick mention enables the window-number alert.
    my $marker_char = $active ? '>' : ' ';
    my $marker_colour = $active ? '%G' : '%K';

    # Inactive channels with new text stay normal gray. An own-nick mention
    # keeps the slash and channel name steady and lights only the window number.
    # Only the current channel name is bright white.
    my $state_colour = $is_muted
        ? '%K'
        : ($active
            ? '%W'
            : (($has_message_activity || $has_nick_attention) ? '%w' : '%K'));
    my $refnum_raw = '' . int($entry->{refnum});
    my $alert = $has_nick_attention && !$is_muted
        && Irssi::settings_get_bool('matrix_blink_numbers');
    my $refnum_colour = $alert ? matrix_number_colour()
        : (!$active && !$is_muted && $has_nick_attention) ? '%G' : $state_colour;
    my $refnum_label = $refnum_colour . $refnum_raw;
    my $refnum_padding = ' ' x ($refnum_width - length($refnum_raw));
    my $marker_plain = $marker_char . ' ';
    my $marker_formatted = $marker_colour . $marker_char . '%K ';
    my $refnum_plain = $refnum_padding . $refnum_raw;
    # Padding stays neutral; only the actual number changes colour.
    my $refnum_formatted = '%K' . $refnum_padding . $refnum_label;

    my $hidden = exists $matrix_hidden_channels{$activity_key};
    my $has_oper = !$hidden && netbar_oper_channel_has_other_oper(
        $entry->{channel},
        $entry->{server},
    );
    my $oper_plain = $has_oper ? ' *' : '';
    my $oper_formatted = $has_oper ? ' %K*' . $state_colour : '';

    my $mode_plain = $hidden ? '' : netbar_channel_mode_plain($entry->{channel}->{mode} // '');
    my $shown_mode_plain = $active ? $mode_plain : '';
    my $shown_mode_formatted = $active && !$hidden
        ? ($is_muted
            ? '%K(' . netbar_format_dynamic_text($mode_plain) . '%K)'
            : netbar_mode_formatted($mode_plain))
        : '';

    my $unread = length($activity_key) ? ($channel_unread_count{$activity_key} // 0) : 0;
    my $mention = $has_nick_attention && !$is_muted ? $matrix_mentions{$activity_key} : undef;
    my $age = $mention ? matrix_pm_age_label($mention->{last}) : '';
    my $age_suffix = length($age) ? ' · ' . $age : '';
    my $unread_plain = $unread > 0 ? ' (' . $unread . ')' : '';
    my $unread_formatted = length($unread_plain) ? $state_colour . $unread_plain : '';

    my $name_plain = $hidden ? $matrix_hidden_label : netbar_plain_dynamic_text($entry->{name});
    if (defined($max_item_width) && $max_item_width > 0) {
        # Preserve the number and control strip even on a narrow split.
        my $mode_width = length($shown_mode_plain) ? matrix_text_width($shown_mode_plain) + 2 : 0;
        my $room = $max_item_width - matrix_text_width($marker_plain . $refnum_plain . '/')
            - $mode_width - length($oper_plain) - length($unread_plain);
        if ($room < 4 && $mode_width) {
            $room += $mode_width;
            $shown_mode_plain = $shown_mode_formatted = '';
        }
        if ($room < 3 && length $oper_plain) {
            $room += length $oper_plain;
            $oper_plain = $oper_formatted = '';
        }
        if ($room < 2 && length $unread_plain) {
            $room += length $unread_plain;
            $unread_plain = $unread_formatted = '';
        }
        $age_suffix = '' if $room - matrix_text_width($age_suffix) < 4;
        $room -= matrix_text_width($age_suffix);
        $name_plain = $room >= 4 ? 'hide' : '--' if $hidden && $room < length($name_plain);
        $name_plain = netbar_truncate_name($name_plain, $room);
    }
    my $name_formatted = netbar_format_dynamic_text($name_plain);

    my $plain = $marker_plain . $refnum_plain . '/' . $name_plain . $unread_plain . $age_suffix . $oper_plain;
    $plain .= '(' . $shown_mode_plain . ')' if length $shown_mode_plain;

    # Reserve every channel's mode width and two trailing operator-marker cells.
    # A yellow " *" can therefore appear after the channel name without moving
    # the following columns or exposing the theme background.
    # Reserve a stable age width during automatic sizing, as for private rows.
    my $age_reserve = length($age_suffix) && !defined($max_item_width) ? ' · 9999d' : $age_suffix;
    my $reserved_plain = $marker_plain . $refnum_plain . '/'
        . $name_plain . $unread_plain . $age_reserve . ' *';
    $reserved_plain .= '(' . $mode_plain . ')' if length $mode_plain;

    my $formatted = $marker_formatted
        . $refnum_formatted
        . '%K/' . $state_colour
        . $name_formatted
        . $unread_formatted
        . (length($age_suffix) ? '%K' . $age_suffix . $state_colour : '')
        . $oper_formatted
        . $shown_mode_formatted;

    return {
        plain          => $plain,
        controls       => ($entry->{pinned} ? 'P' : 'p') . ($is_muted ? 'M' : 'm')
            . ($hidden ? 'H' : 'h'),
        reserved_plain => $reserved_plain,
        alert_number   => $alert ? $refnum_raw : undef,
        formatted      => $formatted,
    };
}

# Return natural widths shared by corresponding columns of every network. The
# sidebar intentionally uses one column, but the helpers remain generic so
# keyboard navigation and rendering share exactly the same row-major geometry.
sub netbar_shared_column_widths {
    my ($network_data_ref, $columns) = @_;
    my @widths = (0) x $columns;

    for my $data (@$network_data_ref) {
        my $display_ref = $data->{display} || [];
        for my $index (0 .. $#$display_ref) {
            my $column = netbar_grid_column_for_index($index, $columns);
            my $width = matrix_text_width($display_ref->[$index]->{reserved_plain});
            $widths[$column] = $width if $width > $widths[$column];
        }
    }

    return @widths;
}

sub netbar_grid_column_for_index {
    my ($index, $columns) = @_;
    $index = int($index // 0);
    $columns = int($columns // 1);
    $columns = 1 if $columns < 1;
    return $index % $columns;
}

sub netbar_grid_position_for_index {
    my ($index, $columns) = @_;
    $index = int($index // 0);
    $columns = int($columns // 1);
    $columns = 1 if $columns < 1;
    return (int($index / $columns), $index % $columns);
}

sub netbar_grid_index_for_position {
    my ($row, $column, $columns, $count) = @_;
    $row = int($row // 0);
    $column = int($column // 0);
    $columns = int($columns // 1);
    $count = int($count // 0);
    return undef if $row < 0 || $column < 0
        || $column >= $columns || $count < 1;

    my $index = $row * $columns + $column;
    return undef if $index >= $count;
    return $index;
}

sub netbar_grid_row_count {
    my ($count, $columns) = @_;
    $count = int($count // 0);
    $columns = int($columns // 1);
    $columns = 1 if $columns < 1;
    return 0 if $count < 1;
    return int(($count + $columns - 1) / $columns);
}

sub netbar_grid_edge_index_for_column {
    my ($count, $columns, $column, $direction) = @_;
    $count = int($count // 0);
    return undef if $count < 1;
    $columns = int($columns // 1);
    $columns = 1 if $columns < 1;
    $column = int($column // 0);
    $column = 0 if $column < 0;
    $column = $columns - 1 if $column >= $columns;

    my $rows = netbar_grid_row_count($count, $columns);
    if (defined($direction) && $direction < 0) {
        for (my $row = $rows - 1; $row >= 0; $row--) {
            my $index = netbar_grid_index_for_position(
                $row, $column, $columns, $count
            );
            return $index if defined $index;
        }
        return $count - 1;
    }

    for my $row (0 .. $rows - 1) {
        my $index = netbar_grid_index_for_position(
            $row, $column, $columns, $count
        );
        return $index if defined $index;
    }
    return 0;
}

# Distance from the selected row, measured in existing sidebar cells.
# Only the last few rows brighten. The rest of a long rail stays constant
# so moving one line does not invalidate every row above the selection.
my @netbar_rail_palette = ($ENV{TERM} // '') =~ /(?:256|direct|truecolor)/i
    ? ('%X1p', '%X1j', '%X1c', '%X16')  # 41, 35, 28, 22
    : ('%G', '%g');

sub netbar_rail_colour {
    my ($accents, $distance) = @_;
    if ($matrix_style ne 'classic' && $accents) {
        my @trail = reverse matrix_trail();
        return $trail[$distance] // $trail[-1];
    }
    return '%G' unless $accents;
    return $netbar_rail_palette[$distance] // $netbar_rail_palette[-1];
}

# Use the last indentation cell only on the visible page. The PM title and
# the up-pager use the same path as the query rows. No new mouse targets.
sub netbar_pm_rail {
    my ($width, $distance) = @_;
    return '%0%W' . (' ' x ($width - 1))
        . netbar_rail_colour(1, $distance) . ($distance ? '│' : '└');
}

sub matrix_pm_page_row {
    my ($network, $direction, $count, $prefix, $rail) = @_;
    my $label = ($direction < 0 ? '^ ' : 'v ') . $count;
    my $plain = (' ' x ($prefix + 2)) . $label;
    return {
        key => lc($network) . "\0pw_page\0" . $direction,
        text => defined($rail) ? $rail . '%K  ' . $label : '%0%K' . $plain,
        plain_length => matrix_text_width($plain),
        pm_network => $network, mouse_network => $network,
        mouse_kind => 'pm_page', mouse_direction => $direction,
        mouse_x_start => $prefix,
    };
}

# Compact one network without changing its windows, keys, or unread state.
# A mention is already counted in the channel total. Server notices keep a
# separate Status label so an incoming PM cannot make Status blink.
sub netbar_folded_header {
    my ($data, $width) = @_;
    my $count = $data->{pm_page}{pending};
    my $urgent = $count > 0;
    for my $ch (@{ $data->{channels} }) {
        my $key = netbar_channel_key($ch->{server}, $ch->{name});
        $count += $channel_unread_count{$key} // 0;
        $urgent ||= $nick_attention{$key};
    }
    my $badge = $count ? ' ' . ($count > 999 ? '999+' : $count) : '';
    my $status = $data->{has_status_attention} ? ' Status' : '';
    my $room = $width - 7 - length($badge) - length($status);
    if ($room < 1) {
        # On very narrow panes keep a legible tag and its button.
        $status = '';
        $room = $width - 7 - length($badge);
    }
    my $name = netbar_truncate_name($data->{network_plain}, $room);
    my $border = $data->{is_active} && Irssi::settings_get_bool('matrix_panel_accents')
        ? netbar_rail_colour(1, 0) : '%K';
    # The unread count includes ordinary traffic. Only pending private
    # messages and own-nick mentions qualify for a blinking control.
    my $blink = $urgent && matrix_motion_allowed() && Irssi::settings_get_bool('matrix_blink_numbers');
    my $accent = matrix_accent();
    my $plus_colour = $blink ? matrix_number_colour() : $accent;
    my $text = '%0%W ' . $border . '[%W' . netbar_format_dynamic_text($name)
        . $border . '] %K[' . $plus_colour . '+%K]' . ($urgent ? $accent : '%w') . $badge;
    # Terminal coordinates are one-based. Measure the actual truncated name.
    my $plus_col = 6 + matrix_text_width($name);
    my $length = $plus_col + 1 + length($badge);
    $text .= ($matrix_alert_bright ? '%W' : '%K') . $status if length $status;
    return {
        key => lc($data->{network}) . "\0header",
        text => $text, plain_length => $length + length($status),
        plus_col => $blink ? $plus_col : undef,
        status_start => length($status) ? $length + 2 : undef,
        collapsed => 1, selected => $data->{is_active},
        section_network => $data->{network}, mouse_kind => 'network',
        mouse_network => $data->{network}, mouse_x_start => 1,
    };
}

sub netbar_build_sidebar_layout_rows {
    # Use one Irssi channel enumeration for this render only. A later
    # close must include joins, parts and reconnects while the menu was open.
    my %by_network;
    my @networks = netbar_connected_networks(\%by_network);
    my @network_data;
    my $refnum_width = 2;
    my $window_width = netbar_active_width();
    my $channel_prefix_length = $CHANNEL_PREFIX_LENGTH;
    my $controls_mode = matrix_controls_mode();
    my $strip_width = $controls_mode eq 'off' || $window_width < 19
        ? 0 : ($window_width < 23 ? 6 : 7);
    my $body_width = $window_width - $strip_width;
    my $accents = Irssi::settings_get_bool('matrix_panel_accents');

    # First collect all networks and determine widths shared by channel rows.
    # QUERY identity is always kept as server tag + nick for exact clicks.
    for my $network (@networks) {
        my @channels = netbar_channel_entries_for_network(
            $network, $by_network{lc $network} || []);
        my ($identity_plain, $identity_formatted) =
            netbar_status_identity_data($network);
        my $network_plain = netbar_plain_dynamic_text($network);
        my $network_server = netbar_server_for_network($network);
        my $is_away = $network_server
            && $network_server->{connected}
            && $network_server->{usermode_away}
            ? 1 : 0;
        my $away_reason = $is_away
            ? netbar_plain_dynamic_text(netbar_away_reason_for_server($network_server))
            : '';

        for my $entry (@channels) {
            my $digits = length('' . int($entry->{refnum}));
            $refnum_width = $digits if $digits > $refnum_width;
        }
        push @network_data, {
            network              => $network,
            network_plain        => $network_plain,
            identity_plain       => $identity_plain,
            identity_formatted   => $identity_formatted,
            is_active            => netbar_network_is_active($network),
            status_active        => netbar_status_network_is_active($network),
            is_away              => $is_away,
            away_reason          => $away_reason,
            has_status_attention => $status_attention_by_network{lc $network} ? 1 : 0,
            channels             => \@channels,
            pm_page              => matrix_pm_page_data($network, $collapsed_networks{lc $network}),
        };
    }

    # Build equally wide network headers and preliminary channel
    # representations. The header is now its own row; channel rows below it
    # can therefore use the complete terminal width while retaining one shared
    # grid across every network.
    for my $data (@network_data) {
        # Use the same bright white for every network and normal white for Status.
        my $name = netbar_truncate_name($data->{network_plain}, $window_width - 7);
        $data->{header_plain} = '[' . $name . '] [-]';
        my $bracket = $accents && $data->{is_active} ? netbar_rail_colour(1, 0) : '%K';
        $data->{header_formatted} = $bracket . '[%W'
            . netbar_format_dynamic_text($name) . $bracket . '] %K[%G-%K]';

        my $status_active = $data->{status_active} ? 1 : 0;
        my $marker_plain = $status_active ? '> ' : '  ';
        my $marker_text = $status_active ? '%G>%K ' : '%K  ';
        my $status_colour = $data->{has_status_attention}
            ? ($matrix_alert_bright ? '%W' : '%K') : '%w';
        my $identity_colour = $status_active ? '%W' : '%K';
        my $identity_gap = length($data->{identity_plain}) ? '   ' : '';
        my ($away_plain, $away_formatted) = ('', '');
        if ($data->{is_away}) {
            my $max = Irssi::settings_get_int(
                'network_statusbars_away_max_length'
            );
            $max = 32 if !defined($max) || $max < 1;
            $max = 120 if $max > 120;
            my $reason = netbar_truncate_name(
                $data->{away_reason} // '', $max
            );
            if (length $reason) {
                $away_plain = '  Away: ' . $reason;
                $away_formatted = '%K  Away:%w '
                    . netbar_format_dynamic_text($reason);
            }
            else {
                $away_plain = '  Away';
                $away_formatted = '%K  Away';
            }
        }

        $data->{status_plain} = $marker_plain . 'Status'
            . $identity_gap . $data->{identity_plain};
        $data->{status_formatted} = $marker_text
            . $status_colour . 'Status%K'
            . $identity_gap . $identity_colour
            . $data->{identity_formatted};
        $data->{away_plain} = $away_plain;
        $data->{away_formatted} = $away_formatted;

        $data->{display} = [ map {
            netbar_channel_display_data($_, undef, $refnum_width)
        } @{ $data->{channels} } ];
    }

    # Every network uses the same column count and the same width for every
    # corresponding column. This keeps all channel starts vertically aligned,
    # even though every network name now occupies a separate row above them.
    my $columns = 1;

    my @widths = netbar_shared_column_widths(\@network_data, $columns);
    my $total = $channel_prefix_length + 3 * ($columns - 1) + 1;
    $total += $_ for @widths;

    # If even one shared column cannot fit, truncate all networks to the same
    # maximum item width so their grid still remains aligned.
    if ($columns == 1 && $total > $body_width) {
        my $max_item_width = $body_width - $channel_prefix_length;
        $max_item_width = 4 if $max_item_width < 4;

        for my $data (@network_data) {
            $data->{display} = [ map {
                netbar_channel_display_data($_, $max_item_width, $refnum_width)
            } @{ $data->{channels} } ];
        }
        @widths = netbar_shared_column_widths(\@network_data, $columns);
        $widths[0] = $max_item_width if $widths[0] > $max_item_width;
    }

    my @rows;

    for my $network_index (0 .. $#network_data) {
        my $data = $network_data[$network_index];
        # One fully black separator row between network blocks.
        if ($network_index > 0) {
            my $previous = $network_data[$network_index - 1]->{network};
            push @rows, {
                key          => '__network_gap__' . "\0"
                    . lc($previous) . "\0" . lc($data->{network}),
                text         => '%0%W',
                plain_length => 0,
            };
        }
        # Measure expanded rows even when folded to keep the chat width stable.
        if (!$netbar_sidebar_measuring && $collapsed_networks{lc $data->{network}}) {
            push @rows, netbar_folded_header($data, $window_width);
            next;
        }
        my $display_ref = $data->{display};
        my $block_start = scalar @rows;

        # First row of each block: network name and own identity only.
        push @rows, {
            key          => lc($data->{network}) . "\0header",
            text         => '%0%W ' . $data->{header_formatted},
            plain_length => 1 + matrix_text_width($data->{header_plain}),
            fold_start   => matrix_text_width($data->{header_plain}) - 2,
            mouse_kind   => 'network',
            mouse_network => $data->{network},
            mouse_x_start => 1,
        };

        my $active_index;
        for my $index (0 .. $#{ $data->{channels} }) {
            if ($data->{channels}->[$index]->{active}) {
                $active_index = $index;
                last;
            }
        }

        {
            # Status is informational and deliberately outside channel-arrow
            # navigation. Its short rail is shown only after an explicit
            # Alt+1 or /WINDOW 1. Channel navigation starts below the visual
            # gap, so Status can never look like another channel entry.
            my $status_selected = $data->{is_active}
                && $data->{status_active};
            my $marker_spaces = ' ' x ($channel_prefix_length - 1);
            my $marker_plain = $status_selected
                ? $marker_spaces . '│'
                : '';
            my $marker_text = $status_selected
                ? '%0%W' . $marker_spaces . netbar_rail_colour($accents, 1) . '│'
                : '%0%W';

            push @rows, {
                key          => lc($data->{network}) . "\0header_gap",
                text         => $marker_text,
                plain_length => length($marker_plain),
            };

            my $guide_active = $status_selected ? 1 : 0;
            # When AWAY is visible, extend the selected Status rail through the
            # Status row and terminate it on the dedicated Away row below.
            my $guide_char = $data->{is_away} ? '│' : '└';
            my $prefix_plain = $guide_active
                ? ((' ' x ($channel_prefix_length - 1)) . $guide_char)
                : (' ' x $channel_prefix_length);
            my $prefix_text = $guide_active
                ? ('%0%W' . (' ' x ($channel_prefix_length - 1))
                    . netbar_rail_colour($accents, 0) . $guide_char)
                : ('%0%W' . (' ' x $channel_prefix_length));

            push @rows, {
                key          => lc($data->{network}) . "\0status",
                text         => $prefix_text . $data->{status_formatted},
                selected     => $status_selected ? 1 : 0,
                # 1-based position after the rail and the two marker cells.
                status_start => $data->{has_status_attention}
                    ? matrix_text_width($prefix_plain) + 3 : undef,
                plain_length => matrix_text_width($prefix_plain)
                    + matrix_text_width($data->{status_plain}),
                mouse_kind   => 'status',
                mouse_network => $data->{network},
                mouse_x_start => $channel_prefix_length,
            };

            if ($data->{is_away}) {
                my $away_guide_char = '└';
                my $away_prefix_plain = $guide_active
                    ? ((' ' x ($channel_prefix_length - 1))
                        . $away_guide_char)
                    : (' ' x $channel_prefix_length);
                my $away_prefix_text = $guide_active
                    ? ('%0%W' . (' ' x ($channel_prefix_length - 1))
                        . netbar_rail_colour($accents, 1) . $away_guide_char)
                    : ('%0%W' . (' ' x $channel_prefix_length));

                push @rows, {
                    key          => lc($data->{network}) . "\0away",
                    text         => $away_prefix_text
                        . ($data->{away_formatted} // '%K  Away'),
                    plain_length => matrix_text_width($away_prefix_plain)
                        + matrix_text_width($data->{away_plain} // '  Away'),
                    mouse_kind   => 'status',
                    mouse_network => $data->{network},
                    mouse_x_start => $channel_prefix_length,
                };
            }

            # One dedicated spacer separates Status/Away from every #channel.
            # Under a visible Away row it is completely blank, as requested;
            # otherwise an active channel may keep only its independent rail.
            my $channel_selected = $data->{is_active}
                && defined($active_index);
            my $channel_gap_plain = $channel_selected && !$data->{is_away}
                ? $marker_spaces . '│'
                : '';
            my $channel_gap_text = $channel_selected && !$data->{is_away}
                ? '%0%W' . $marker_spaces
                    . netbar_rail_colour($accents, 1 + int($active_index / $columns)) . '│'
                : '%0%W';

            push @rows, {
                key          => lc($data->{network}) . "\0status_gap",
                text         => $channel_gap_text,
                plain_length => length($channel_gap_plain),
            };
        }

        # Following rows: responsive, shared channel grid spanning the full
        # width. The rail reuses the fixed prefix or the existing separator,
        # stays perfectly vertical and terminates as ``└>`` on the active row.
        if (@$display_ref) {
            my $active_column = defined($active_index) ? ($active_index % $columns) : undef;
            my $active_row    = defined($active_index) ? int($active_index / $columns) : undef;
            my $row_count = int((@$display_ref + $columns - 1) / $columns);

            for my $row_index (0 .. $row_count - 1) {
                my @parts;
                my @plain_parts;
                my $first = $row_index * $columns;

                for my $column (0 .. $columns - 1) {
                    my $index = $first + $column;
                    last if $index > $#$display_ref;

                    my $part = $display_ref->[$index];
                    my $padding = ' ' x (
                        $widths[$column] - matrix_text_width($part->{plain})
                    );
                    push @parts, $part->{formatted} . $padding;
                    push @plain_parts, $part->{plain} . $padding;
                }

                my $guide_active = $data->{is_active}
                    && defined($active_column)
                    && defined($active_row)
                    && $row_index <= $active_row;
                my $guide_end = $guide_active && $row_index == $active_row;
                my $guide_char = $guide_end ? '└' : '│';
                my $guide_colour = $guide_active
                    ? netbar_rail_colour($accents, $active_row - $row_index) : '';

                # Column one has no normal separator before it, so its rail uses
                # the final cell of the fixed prefix. On the active row the prefix
                # ends in ``└`` and the channel item begins with green ``>``, giving
                # a compact ``└>``. Earlier rows use ``│`` in exactly the same cell.
                my $prefix_plain = ($guide_active && $active_column == 0)
                    ? ((' ' x ($channel_prefix_length - 1)) . $guide_char)
                    : (' ' x $channel_prefix_length);
                my $prefix_text = ($guide_active && $active_column == 0)
                    ? ('%0%W' . (' ' x ($channel_prefix_length - 1))
                        . $guide_colour . $guide_char)
                    : '%0%W' . (' ' x $channel_prefix_length);

                my $channel_text = '';
                my $channel_plain = '';
                for my $column (0 .. $#parts) {
                    if ($column > 0) {
                        if ($guide_active && $column == $active_column) {
                            # Keep the separator at three cells. ``  └`` followed
                            # by the channel's green ``>`` becomes ``  └>`` without
                            # shifting any column; rows above use ``  │``.
                            $channel_text .= '%K  ' . $guide_colour . $guide_char;
                            $channel_plain .= '  ' . $guide_char;
                        }
                        else {
                            $channel_text .= '%K : ';
                            $channel_plain .= ' : ';
                        }
                    }
                    $channel_text .= $parts[$column];
                    $channel_plain .= $plain_parts[$column];
                }

                my %mouse_target;
                my $entry = $data->{channels}->[$first];
                if ($entry && $entry->{server}) {
                    %mouse_target = (
                        mouse_kind       => 'channel',
                        mouse_network    => $data->{network},
                        mouse_tag        => netbar_server_tag($entry->{server}),
                        mouse_name       => $entry->{name} // '',
                        mouse_connection => matrix_connection_identity($entry->{server}),
                        mouse_x_start    => $channel_prefix_length,
                        mouse_id         => $entry->{channel}{_irssi},
                    );
                    if ($strip_width) {
                        my $slots = $display_ref->[$first]{controls};
                        $mouse_target{controls} = $slots;
                        $mouse_target{control_x} = $body_width + 1;
                        if ($netbar_sidebar_measuring) {
                            # Counters, changing ages and hide/mute toggles must not
                            # move the click targets. Use only the natural width and
                            # reserve room for a typical " (12) · now" or modes.
                            my $name_cells = matrix_text_width(netbar_plain_dynamic_text($entry->{name}));
                            my $extra = matrix_text_width(netbar_channel_mode_plain($entry->{channel}{mode})) + 4;
                            $extra = 11 if $extra < 11;
                            my $content = $name_cells + $extra;
                            $content = 15 if $content < 15;
                            $mouse_target{width_requirement} = $channel_prefix_length
                                + 2 + $refnum_width + 1 + $content + $strip_width - 1;
                        }
                    }
                }

                push @rows, {
                    key          => lc($data->{network}) . "\0channels\0" . $row_index,
                    text         => $prefix_text . $channel_text,
                    selected     => $guide_end ? 1 : 0,
                    alert_number => $display_ref->[$first]{alert_number},
                    number_end   => $channel_prefix_length + 2 + $refnum_width,
                    plain_length => matrix_text_width($prefix_plain)
                        + matrix_text_width($channel_plain),
                    %mouse_target,
                };
            }
        }

        my $pm_page = $data->{pm_page};
        if (@{ $pm_page->{entries} }) {
            my $entries = $pm_page->{entries};
            my $active_window = Irssi::active_win();
            my $focus;
            for my $i (0 .. $#$entries) {
                my $query = $entries->[$i]{query};
                if ($active_window && $query->is_active()
                        && $query->window()->{refnum} == $active_window->{refnum}) {
                    $focus = $i;
                    last;
                }
            }
            my $show_rail = $accents && defined($focus);
            my $heading = $show_rail
                ? netbar_pm_rail($channel_prefix_length, $focus + 1 + ($pm_page->{before} ? 1 : 0)) . '%K  PM'
                : '%0%K' . (' ' x ($channel_prefix_length + 2)) . 'PM';
            push @rows, {
                key => lc($data->{network}) . "\0pw_gap",
                text => '%0%W', plain_length => 0, pm_network => $data->{network},
            }, {
                key => lc($data->{network}) . "\0pw_header",
                text => $heading,
                plain_length => $channel_prefix_length + 4,
                pm_network => $data->{network},
            };
            if ($pm_page->{before}) {
                my $rail = $show_rail ? netbar_pm_rail($channel_prefix_length, $focus + 1) : undef;
                push @rows, matrix_pm_page_row($data->{network}, -1, $pm_page->{before},
                    $channel_prefix_length, $rail);
            }
            for my $i (0 .. $#$entries) {
                my $entry = $entries->[$i];
                my $query = $entry->{query};
                my $selected = defined($focus) && $i == $focus;
                my $prefix_text = $show_rail && $i <= $focus
                    ? netbar_pm_rail($channel_prefix_length, $focus - $i)
                    : '%0%W' . (' ' x $channel_prefix_length);
                my $prefix = (' ' x $channel_prefix_length) . ($selected ? '> ' : '  ');
                my $available = $window_width - matrix_text_width($prefix) - 1;
                $available = 1 if $available < 1;
                my $rendered = matrix_sidebar_render_activity_entry($entry, $available);
                next unless $rendered;
                push @rows, {
                    key => lc($entry->{tag}) . "\0query\0" . matrix_tag_casefold($entry->{tag}, $entry->{nick}),
                    text => $prefix_text
                        . ($selected ? '%G> ' : '  ') . $rendered->{text},
                    plain_length => matrix_text_width($prefix . $rendered->{plain}),
                    alert_number => $rendered->{alert_number},
                    number_end   => $channel_prefix_length + 2 + length($entry->{refnum}),
                    # Reserve an age suffix even on read rows: minute changes
                    # never resize the sidebar or shift the conversation pane.
                    width_requirement => matrix_text_width($prefix
                        . $entry->{refnum} . '/' . $entry->{plain_nick} . ' (999) · 9999d'),
                    selected => $selected ? 1 : 0,
                    mouse_kind => 'query', mouse_network => $data->{network},
                    pm_network => $data->{network},
                    mouse_tag => $entry->{tag}, mouse_name => $entry->{nick},
                    mouse_connection => matrix_connection_identity($query->{server}),
                    mouse_x_start => $channel_prefix_length,
                };
            }
            push @rows, matrix_pm_page_row($data->{network}, 1, $pm_page->{after}, $channel_prefix_length)
                if $pm_page->{after};
        }
        $rows[$_]->{section_network} = $data->{network}
            for $block_start .. $#rows;


    }

    return @rows;
}

# Active rendering path: build_sidebar_layout_rows -> sidebar_render ->
# incremental TextBuffer patch. Historical Act/inline helpers above are kept
# callable for compatibility, but do not own current bars or redraw timers.
sub netbar_build_layout_rows {
    return netbar_build_sidebar_layout_rows();
}

sub netbar_hide_standard_identity_items {
    # Compatibility no-op: hiding belongs exclusively to apply_chrome, so a
    # stale external caller cannot hide native bars while /netbars is OFF.
    return;
}

sub netbar_restore_standard_identity_items {
    if (Irssi::settings_get_bool('network_statusbars_enabled')) {
        Irssi::settings_set_bool('network_statusbars_replace_standard', 0);
        $netbar_keep_native_identity = 1;
        matrix_with_frozen_refresh(sub {
            matrix_restore_saved_statusbars(qw(window window_inact));
        });
        return;
    }
    return if $netbar_native_ui_restored;
    # Mark first: statusbar commands emit synchronous setup/resize callbacks.
    $netbar_native_ui_restored = 1;
    matrix_with_frozen_refresh(sub {
        matrix_disable_owned_statusbars();
        matrix_restore_saved_statusbars();
    });
}

sub netbar_apply_standard_bar_choice {
    if (!Irssi::settings_get_bool('network_statusbars_enabled')) {
        netbar_restore_standard_identity_items();
    }
}

sub netbar_native_ui_reread {
    return if $matrix_unloading;
    matrix_profile_reread();
    # /RELOAD replaced the active keymap. Drop old tracking before inspecting
    # the newly loaded native bindings, then install each hook exactly once.
    my $config = matrix_read_persisted_config();
    netbar_mouse_uninstall();
    $matrix_mouse_raw_bindings_installed = 0;
    if (length $config) {
        %matrix_saved_key_bindings = ();
        matrix_snapshot_key_bindings_from_config($config);
        matrix_snapshot_statusbars_from_text($config);
    }
    matrix_read_runtime_ui();
    $pmu_previous_autocreate_own_query = Irssi::settings_get_bool('autocreate_own_query') ? 1 : 0;
    $matrix_previous_timestamp_format = Irssi::settings_get_str('timestamp_format');
    $matrix_previous_hilight_nick_matches_everywhere =
        Irssi::settings_get_bool('hilight_nick_matches_everywhere') ? 1 : 0;
    $netbar_sidebar_autostick_saved = Irssi::settings_get_bool('autostick_split_windows') ? 1 : 0
        if $netbar_sidebar_autostick_owned;
    Irssi::settings_set_bool('autocreate_own_query', 1);
    local $matrix_writing_bind = 1;
    Irssi::command('^bind ^X command MATRIXNETNEXT') unless $matrix_user_bound{'^X'};
    netbar_install_navigation_bindings();
    netbar_mouse_install();
    $netbar_native_ui_restored = 0;
    netbar_schedule_refresh();
}

sub netbar_refresh_all {
    my ($restored_width) = @_;
    # A direct refresh must cancel a refresh which is already queued. Merely
    # forgetting its id leaves a CODE callback registered against the script
    # after /UNLOAD and is the reload-time duplicate-bar/crash race.
    if (defined $refresh_timer) {
        Irssi::timeout_remove($refresh_timer);
        undef $refresh_timer;
    }
    return if $matrix_unloading || $netbar_sidebar_shutting_down;

    matrix_with_frozen_refresh(sub {
    unless (Irssi::settings_get_bool('network_statusbars_enabled')) {
        netbar_sidebar_teardown(1) if length($netbar_sidebar_owner_id) || $netbar_sidebar_autostick_owned;
        netbar_restore_standard_identity_items();
        $netbar_mouse_layout_width = 0;
        $netbar_mouse_layout_height = 0;
        $force_layout = 0;
        netbar_mouse_apply_setting() if defined &netbar_mouse_apply_setting;
        return;
    }

    $netbar_native_ui_restored = 0;
    if (netbar_sidebar_ensure_layout(undef, $restored_width)) {
        $netbar_sidebar_warned = 0;
        my $panel = $restored_width ? netbar_sidebar_window() : undef;
        if ($panel && $panel->{width} == $restored_width) {
            # SHOW still exposes the full pre-split view. Leave its buffer
            # untouched for the pre-draw handler. Keep a fallback refresh
            # for clients which do not emit 'mainwindow resized'.
            netbar_schedule_refresh();
        }
        else {
            netbar_sidebar_render(1);
        }
        # Re-evaluate only after the final split has settled. The earlier
        # resize notification belongs to a transient terminal geometry.
        matrix_author_queue() if $force_layout && !defined($netbar_mouse_resize_tag);
        $force_layout = 0;
        netbar_mouse_apply_setting() if defined &netbar_mouse_apply_setting;
        return;
    }

    if (!$netbar_sidebar_warned) {
        my $narrow = !netbar_sidebar_fits();
        Irssi::print(
            $narrow ? 'MATRIX: sidebar paused until the terminal is at least 42 columns wide.'
                : Irssi::window_find_name($SIDEBAR_NAME) && !netbar_sidebar_window()
                    ? 'MATRIX: reserved panel name in use. Rename the existing window and run /netbars refresh.'
                    : 'network_statusbars: sidebar creation failed; panel unavailable.',
            $narrow ? Irssi::MSGLEVEL_CLIENTNOTICE() : Irssi::MSGLEVEL_CLIENTERROR(),
        );
        $netbar_sidebar_warned = 1;
    }

    $force_layout = 0;
    netbar_mouse_apply_setting() if defined &netbar_mouse_apply_setting;
    });
}

sub netbar_run_scheduled_refresh {
    # timeout_add_once has already consumed this id. Clear it before entering
    # the normal refresh path so that path does not try to remove itself.
    undef $refresh_timer;
    netbar_refresh_all();
    if ($matrix_privacy && !$matrix_unloading) {
        # This one-shot callback owns the completed sidebar batch. Do
        # not leave the entry cursor visible until a busy IRC socket
        # yields to the next writable-terminal event.
        netbar_matrix_input_cursor_commit();
        matrix_clock_pulse();
    }
}

sub netbar_schedule_refresh {
    return if $matrix_unloading || $netbar_sidebar_shutting_down;
    $netbar_sidebar_width_dirty = 1;
    return if defined $refresh_timer;
    $refresh_timer = Irssi::timeout_add_once(
        75,
        'netbar_run_scheduled_refresh',
        '',
    );
}

sub netbar_force_rebuild {
    undef $netbar_mouse_drag;
    return if $matrix_unloading || $netbar_sidebar_shutting_down;
    $netbar_sidebar_width_dirty = 1;
    $force_layout = 1;
    netbar_apply_standard_bar_choice();
    netbar_refresh_all();
}

# ----- Efficient IRC-operator discovery ------------------------------------


sub netbar_oper_wire_outgoing {
    my ($server, $line_ref) = @_;
    return if $matrix_unloading || !$server;
    my $line = ref($line_ref) ? $$line_ref : $line_ref;
    return unless defined($line)
        && $line =~ /\A(?:\@\S+\s+)?WHO\s+:?(\S+)/i;
    my $mask = $1;
    my $tag = netbar_server_tag($server);
    return unless length $tag;
    return if $oper_who_wire_desynced{$tag};
    my $queue = ($oper_who_wire_queue{$tag} ||= []);
    if (@$queue >= 128 || (@$queue && $queue->[0]{owned} && !$oper_who_active{$tag})) {
        # A stale automatic WHO without 315 can otherwise eat manual replies.
        # Never guess ownership after losing correlation. User WHO is still
        # passed through, and reconnect creates a fresh bounded request queue.
        $oper_who_wire_desynced{$tag} = 1;
        delete $oper_who_wire_queue{$tag};
        netbar_oper_event_who_error($server, '') if $oper_who_active{$tag};
        return;
    }
    push @$queue, {
        mask => matrix_irc_casefold($server, $mask),
        owned => length($oper_who_sending_identity)
            && $oper_who_sending_identity eq matrix_connection_identity($server)
                ? 1 : 0,
    };
}

sub netbar_oper_wire_incoming {
    my ($server, $line) = @_;
    return if $matrix_unloading || !$server || !defined($line);
    return unless $line =~ /\A(?:\@\S+\s+)?(?::\S+\s+)?(352|315|263|416)\s+(.+)\z/s;
    my ($numeric, $data) = ($1, $2);
    my $tag = netbar_server_tag($server);
    return if $oper_who_wire_desynced{$tag};
    my $queue = $oper_who_wire_queue{$tag};
    return unless $queue && @$queue;
    my $request = $queue->[0];
    if ($numeric eq '352') {
        if ($request->{owned}) {
            if ($oper_who_active{$tag}) {
                netbar_oper_event_who_reply($server, $data);
            }
            elsif (Irssi::settings_get_bool('network_statusbars_oper_quiet')) {
                # A timed-out/unloaded collector is gone, but its late rows
                # still belong to this request, not the user's next WHO.
                Irssi::signal_stop();
            }
        }
        return;
    }
    my @parts = split /\s+/, $data;
    my $target = matrix_irc_casefold($server, $parts[1]);
    $target =~ s/^://;
    my $matched = $target eq $request->{mask}
        || ($request->{owned} && $target =~ /\A(?:0|\*|o)\z/);
    $matched = $target eq 'who' if $numeric eq '263';
    return unless $matched;
    shift @$queue;
    delete $oper_who_wire_queue{$tag} unless @$queue;
    if ($request->{owned} && !$oper_who_active{$tag} && $numeric eq '315') {
        Irssi::signal_stop()
            if Irssi::settings_get_bool('network_statusbars_oper_quiet');
        return;
    }
    return unless $request->{owned} && $oper_who_active{$tag};
    if ($numeric eq '315') {
        netbar_oper_event_who_end($server, $data);
    }
    else {
        # Error lines remain visible; an error for another IRC command never
        # aborts our WHO, and cannot consume another request's queue entry.
        netbar_oper_event_who_error($server, $data);
    }
}

sub netbar_oper_note_failure {
    my ($tag) = @_;
    return unless defined($tag) && length($tag);

    my $failures = ($oper_failures{$tag} || 0) + 1;
    $failures = 6 if $failures > 6;
    $oper_failures{$tag} = $failures;

    my $seconds = 60 * (2 ** ($failures - 1));
    $seconds = 3600 if $seconds > 3600;
    $oper_backoff_until{$tag} = time() + $seconds;
}

sub netbar_oper_timeout {
    my ($tag) = @_;
    return unless defined $tag && length $tag;

    delete $oper_who_active{$tag};
    delete $oper_who_collect{$tag};
    delete $oper_who_timeout_tag{$tag};
    my $queue = $oper_who_wire_queue{$tag};
    if ($queue && @$queue > 1 && $queue->[0]{owned}) {
        $oper_who_wire_desynced{$tag} = 1;
        delete $oper_who_wire_queue{$tag};
    }
    netbar_oper_note_failure($tag);
}

sub netbar_oper_finish {
    my ($server) = @_;
    return unless $server;

    my $tag = netbar_server_tag($server);
    return unless length $tag && $oper_who_active{$tag};

    $oper_nicks_by_tag{$tag} = $oper_who_collect{$tag} || {};
    delete $oper_failures{$tag};
    delete $oper_backoff_until{$tag};
    $oper_membership_generation{$tag} =
        ($oper_membership_generation{$tag} || 1) + 1;
    my $prefix = lc($tag) . "\0";
    delete $oper_channel_cache{$_}
        for grep { index($_, $prefix) == 0 } keys %oper_channel_cache;
    delete $oper_who_active{$tag};
    delete $oper_who_collect{$tag};

    if ($oper_who_timeout_tag{$tag}) {
        Irssi::timeout_remove($oper_who_timeout_tag{$tag});
        delete $oper_who_timeout_tag{$tag};
    }

    netbar_schedule_refresh();
}

sub netbar_oper_event_who_reply {
    my ($server, $data) = @_;
    return unless $server && defined $data;

    my $tag = netbar_server_tag($server);
    return unless length $tag && $oper_who_active{$tag};

    # RPL_WHOREPLY: me channel user host server nick flags :hop realname
    my @parts = split /\s+/, $data;
    return unless @parts >= 7;
    Irssi::signal_stop()
        if Irssi::settings_get_bool('network_statusbars_oper_quiet');

    my $who_nick = $parts[5] // '';
    my $flags    = $parts[6] // '';
    return unless length $who_nick && $flags =~ /\*/;

    my $own = matrix_irc_casefold($server, $server->{nick});
    return if length($own) && matrix_irc_casefold($server, $who_nick) eq $own;
    $oper_who_collect{$tag}->{matrix_irc_casefold($server, $who_nick)} = 1;
}

sub netbar_oper_event_who_end {
    my ($server, $data) = @_;
    return unless $server && defined $data;

    my $tag = netbar_server_tag($server);
    return unless length $tag && $oper_who_active{$tag};

    # Called only for the owned head request after its end mask was checked.
    # Ordinary WHO and native channel synchronization never enter this path.
    Irssi::signal_stop()
        if Irssi::settings_get_bool('network_statusbars_oper_quiet');
    netbar_oper_finish($server);
}

sub netbar_oper_event_who_error {
    my ($server, $data) = @_;
    return unless $server;

    my $tag = netbar_server_tag($server);
    return unless length $tag && $oper_who_active{$tag};

    # Keep the server's error numeric visible for diagnostics.
    if ($oper_who_timeout_tag{$tag}) {
        Irssi::timeout_remove($oper_who_timeout_tag{$tag});
        delete $oper_who_timeout_tag{$tag};
    }
    delete $oper_who_active{$tag};
    delete $oper_who_collect{$tag};
    netbar_oper_note_failure($tag);
}

sub netbar_oper_request_for_server {
    my ($server) = @_;
    return unless Irssi::settings_get_bool('network_statusbars_oper_marker');
    return unless $server && $server->{connected};

    my $tag = netbar_server_tag($server);
    return unless length $tag;
    return if ($oper_backoff_until{$tag} || 0) > time();
    return if $oper_who_active{$tag};
    return if $oper_who_wire_desynced{$tag};
    return if @{$oper_who_wire_queue{$tag} || []};
    return if time() - ($oper_who_last_sent{$tag} || 0) < 2;

    $oper_who_active{$tag}  = 1;
    $oper_who_collect{$tag} = {};

    if ($oper_who_timeout_tag{$tag}) {
        Irssi::timeout_remove($oper_who_timeout_tag{$tag});
    }
    $oper_who_timeout_tag{$tag} = Irssi::timeout_add_once(
        $OPER_WHO_TIMEOUT,
        'netbar_oper_timeout',
        $tag,
    );

    # send_raw_now makes the ownership flag cover the actual wire callback.
    # Background WHO is infrequent and independently rate-limited above. Native
    # and manually queued commands retain their ordinary Irssi flood protection.
    $oper_who_last_sent{$tag} = time();
    $oper_who_sending_identity = matrix_connection_identity($server);
    my $sent = eval { $server->send_raw_now('WHO 0 o'); 1 };
    $oper_who_sending_identity = '';
    netbar_oper_event_who_error($server, '') unless $sent;
}

sub netbar_oper_request_by_tag {
    my ($tag) = @_;
    delete $oper_join_timer_tag{$tag};
    my $server = Irssi::server_find_tag($tag);
    netbar_oper_request_for_server($server) if $server;
}

sub netbar_oper_schedule_for_server {
    my ($server, $delay_ms) = @_;
    return unless $server;

    my $tag = netbar_server_tag($server);
    return unless length $tag;
    $delay_ms = 4000 unless defined($delay_ms) && $delay_ms > 0;

    if ($oper_join_timer_tag{$tag}) {
        Irssi::timeout_remove($oper_join_timer_tag{$tag});
    }
    $oper_join_timer_tag{$tag} = Irssi::timeout_add_once(
        $delay_ms,
        'netbar_oper_request_by_tag',
        $tag,
    );
}

sub netbar_oper_invalidate_membership {
    my ($server) = @_;
    return unless $server;

    my $tag = netbar_server_tag($server);
    return unless length $tag;

    $oper_membership_generation{$tag} =
        ($oper_membership_generation{$tag} || 1) + 1;

    my $prefix = lc($tag) . "\0";
    delete $oper_channel_cache{$_}
        for grep { index($_, $prefix) == 0 } keys %oper_channel_cache;

    netbar_schedule_refresh();
}

sub netbar_oper_message_join {
    my ($server) = @_;
    netbar_oper_invalidate_membership($server) if $server;
    # Hundreds of JOINs simply keep moving one timer; one WHO is sent after the
    # burst, never hundreds of WHOIS requests.
    netbar_oper_schedule_for_server($server, 4000);
}

sub netbar_oper_membership_message {
    my ($server) = @_;
    netbar_oper_invalidate_membership($server) if $server;
    netbar_oper_schedule_for_server($server, 2500) if $server;
}

sub netbar_oper_server_connected {
    my ($server) = @_;
    netbar_oper_schedule_for_server($server, 5000);
}

sub netbar_oper_server_disconnected {
    my ($server) = @_;
    my $tag = netbar_server_tag($server);
    return unless length $tag;

    delete $oper_who_wire_queue{$tag};
    delete $oper_who_wire_desynced{$tag};
    delete $oper_who_last_sent{$tag};
    my $away_key = netbar_away_session_key($server);
    if (length $away_key) {
        delete $away_mention_sessions{$away_key};
        delete $matrix_away_confirmed{$away_key};
        delete $matrix_away_pending{$away_key};
        delete $auto_away_servers{$away_key};
    }
    my $status_network = netbar_network_name_for_server($server);
    if (length $status_network) {
        # Navigation belongs to this live network. Reusing the tag later must
        # not resurrect the old channel or private conversation on Ctrl-X.
        delete $last_item_by_network{lc $status_network};
        delete $last_channel_by_network{lc $status_network};
        my $prefix = lc($status_network) . "\0";
        delete $message_activity{$_}
            for grep { index($_, $prefix) == 0 } keys %message_activity;
        delete $nick_attention{$_}
            for grep { index($_, $prefix) == 0 } keys %nick_attention;
        delete $channel_unread_count{$_}
            for grep { index($_, $prefix) == 0 } keys %channel_unread_count;
    }
    delete $status_attention_by_network{lc $status_network} if length $status_network;
    delete $collapsed_networks{lc $status_network} if length $status_network;
    delete $status_attention_quiet_until_by_network{lc $status_network}
        if length $status_network;

    Irssi::timeout_remove($oper_who_timeout_tag{$tag})
        if $oper_who_timeout_tag{$tag};
    Irssi::timeout_remove($oper_join_timer_tag{$tag})
        if $oper_join_timer_tag{$tag};

    delete $oper_nicks_by_tag{$tag};
    delete $oper_membership_generation{$tag};
    delete $oper_failures{$tag};
    delete $oper_backoff_until{$tag};
    my $oper_cache_prefix = lc($tag) . "\0";
    delete $oper_channel_cache{$_}
        for grep { index($_, $oper_cache_prefix) == 0 } keys %oper_channel_cache;
    delete $oper_who_collect{$tag};
    delete $oper_who_active{$tag};
    delete $oper_who_timeout_tag{$tag};
    delete $oper_join_timer_tag{$tag};
}

sub netbar_oper_periodic_refresh {
    for my $server (Irssi::servers()) {
        netbar_oper_request_for_server($server);
    }
}

sub netbar_oper_restart_periodic_timer {
    my $seconds = Irssi::settings_get_int('network_statusbars_oper_refresh_seconds');
    $seconds = 300 if $seconds < 60;
    $seconds = 2147483 if $seconds > 2147483;
    return if $oper_periodic_timer_tag && $oper_period_seconds == $seconds;
    Irssi::timeout_remove($oper_periodic_timer_tag) if $oper_periodic_timer_tag;
    $oper_period_seconds = $seconds;
    $oper_periodic_timer_tag = Irssi::timeout_add(
        $seconds * 1000,
        'netbar_oper_periodic_refresh',
        0,
    );
}

sub netbar_setup_changed {
    matrix_auto_queue();
    matrix_palette_repaint() if !$matrix_unloading && matrix_colour_mode_read();
    matrix_nick_colours_read() unless $matrix_unloading;
    nicklist_schedule_rebuild() unless $matrix_unloading;
    matrix_overlay_sync() unless $matrix_unloading;
    my $keep_native = Irssi::settings_get_bool('network_statusbars_replace_standard') ? 0 : 1;
    $netbar_sidebar_chrome_ready = 0 if $keep_native != $netbar_keep_native_identity;
    undef $netbar_mouse_chat_click;
    undef $netbar_mouse_drag;
    netbar_channel_settings_load();
    netbar_oper_restart_periodic_timer();
    matrix_apply_away_timer();
    netbar_mouse_apply_setting() if defined &netbar_mouse_apply_setting;
    netbar_sidebar_schedule_width_recheck();
    netbar_schedule_refresh();
}

sub netbar_command_netbars {
    my ($data) = @_;
    $data //= '';
    $data =~ s/^\s+//;
    $data =~ s/\s+$//;
    my $command = lc $data;

    if ($command eq '' || $command eq 'refresh') {
        $netbar_sidebar_width_dirty = 1;
        $force_layout = 1 if $command eq '';
        netbar_refresh_all();
        Irssi::print('network_statusbars: refreshed.');
        return;
    }

    if ($command eq 'on') {
        Irssi::settings_set_bool('network_statusbars_enabled', 1);
        $force_layout = 1;
        netbar_apply_standard_bar_choice();
        netbar_refresh_all();
        Irssi::print('network_statusbars: enabled.');
        return;
    }

    if ($command eq 'sidebar') {
        Irssi::settings_set_bool('network_statusbars_enabled', 1);
        $force_layout = 1;
        matrix_apply_dynamic_prompt() if defined &matrix_apply_dynamic_prompt;
        netbar_refresh_all();
        Irssi::print('network_statusbars: left sidebar enabled.');
        return;
    }

    if ($command =~ /^mouse(?:\s+(.*))?$/) {
        my $arg = defined($1) && length($1) ? $1 : 'status';
        netbar_command_mouse($arg);
        return;
    }

    if ($command eq 'off') {
        Irssi::settings_set_bool('network_statusbars_enabled', 0);
        netbar_refresh_all();
        netbar_restore_standard_identity_items();
        Irssi::print('network_statusbars: disabled; standard identity restored.');
        return;
    }

    if ($command eq 'rebuild') {
        netbar_force_rebuild();
        Irssi::print('network_statusbars: rebuilt.');
        return;
    }

    if ($command eq 'opers') {
        # Manual refresh is quiet as well; WHO replies are consumed by the
        # background handlers and nothing is printed into the Status window.
        netbar_oper_periodic_refresh();
        return;
    }

    if ($command eq 'clean') {
        Irssi::settings_set_bool('network_statusbars_replace_standard', 0);
        netbar_restore_standard_identity_items();
        netbar_sidebar_reapply_chrome();
        Irssi::print('network_statusbars: native Irssi identity bar retained.');
        return;
    }

    if ($command eq 'restore') {
        Irssi::settings_set_bool('network_statusbars_replace_standard', 0);
        netbar_restore_standard_identity_items();
        netbar_sidebar_reapply_chrome();
        Irssi::print('network_statusbars: standard nick/window items restored.');
        return;
    }

    Irssi::print('Usage: /netbars [sidebar|on|off|mouse [on|off|status]|refresh|rebuild|opers|clean|restore]');
}

Irssi::settings_add_bool(
    'network_statusbars',
    'network_statusbars_enabled',
    1,
);
Irssi::settings_add_bool(
    'network_statusbars',
    'network_statusbars_replace_standard',
    1,
);
Irssi::settings_add_bool(
    'network_statusbars',
    'network_statusbars_oper_quiet',
    1,
);
Irssi::settings_add_int(
    'network_statusbars',
    'network_statusbars_oper_refresh_seconds',
    300,
);
Irssi::settings_add_int(
    'network_statusbars',
    'network_statusbars_away_max_length',
    32,
);
Irssi::settings_add_int(
    'network_statusbars',
    'network_statusbars_away_sender_limit',
    256,
);
Irssi::settings_add_time(
    'network_statusbars',
    'network_statusbars_away_sender_ttl',
    '6h',
);
Irssi::settings_add_time(
    'network_statusbars',
    'network_statusbars_away_notice_interval',
    '60min',
);
Irssi::settings_add_int(
    'network_statusbars',
    'network_statusbars_away_notice_burst_limit',
    10,
);
Irssi::settings_add_time(
    'network_statusbars',
    'network_statusbars_away_notice_burst_window',
    '60sec',
);
Irssi::settings_add_int(
    'network_statusbars',
    'network_statusbars_away_spam_limit',
    5,
);
Irssi::settings_add_time(
    'network_statusbars',
    'network_statusbars_away_spam_window',
    '60sec',
);
Irssi::settings_add_int(
    'network_statusbars',
    'network_statusbars_away_spam_total_limit',
    20,
);
Irssi::settings_add_int(
    'network_statusbars',
    'network_statusbars_away_mass_unique_limit',
    20,
);
Irssi::settings_add_time(
    'network_statusbars',
    'network_statusbars_away_mass_window',
    '10sec',
);
Irssi::settings_add_int(
    'network_statusbars',
    'network_statusbars_away_report_max_lines',
    200,
);

netbar_restore_reload_state();

# Apply the cursor style selected with /matrix cursor. Script unload restores
# the terminal's configured/default cursor.
netbar_matrix_input_cursor_apply();
netbar_matrix_screen_attach_watch_start();

netbar_channel_settings_load();

Irssi::signal_add_last('message public',         \&netbar_signal_channel_message);
Irssi::signal_add_last('message irc action',     \&netbar_signal_channel_action);
Irssi::signal_add_last('message own_public',     \&netbar_auto_away_channel_activity);
Irssi::signal_add_last('message irc own_action', \&netbar_auto_away_channel_activity);
Irssi::signal_add_last('message own_action',     \&netbar_auto_away_channel_activity);
Irssi::signal_add_first('command window',        \&netbar_window_selection);
Irssi::signal_add_first('send text',             \&netbar_auto_away_send_text_activity);
Irssi::signal_add_first('command me',             \&netbar_auto_away_command_action_activity);
Irssi::signal_add_first('command action',         \&netbar_auto_away_command_action_activity);
Irssi::signal_add_last('print text',             \&netbar_signal_status_print);
Irssi::signal_add_last('window server changed',  \&netbar_status_server_changed);
Irssi::signal_add_last('gui page scrolled',      \&netbar_status_page_scrolled);
Irssi::signal_add_last('window changed',             \&netbar_signal_window_focus_changed);
Irssi::signal_add_last('window changed automatic',   \&netbar_signal_window_focus_changed);
Irssi::signal_add_last('window item changed',        \&netbar_signal_window_focus_changed);
Irssi::signal_add_last('gui window resized',          \&netbar_signal_gui_window_resized);
Irssi::signal_add_last('mainwindow resized',          \&netbar_sidebar_fit_before_draw);
Irssi::signal_add_last('channel created',            \&netbar_signal_channel_ready);
Irssi::signal_add_last('channel joined',             \&netbar_signal_channel_ready);
Irssi::signal_add_last('channel destroyed',          \&netbar_signal_channel_gone);
Irssi::signal_add_last('window destroyed',           \&netbar_signal_window_destroyed);
Irssi::signal_add_last('message join',                \&netbar_oper_message_join);
Irssi::signal_add_last('message part',                \&netbar_oper_membership_message);
Irssi::signal_add_last('message kick',                \&netbar_oper_membership_message);
Irssi::signal_add_last('message quit',                \&netbar_oper_membership_message);
Irssi::signal_add_last('message nick',                \&netbar_oper_membership_message);
Irssi::signal_add_last('message nick',                \&netbar_signal_query_nick_changed);
Irssi::signal_add_last('query destroyed',             \&netbar_signal_query_destroyed);
Irssi::signal_add_last('server connected',            \&netbar_oper_server_connected);
Irssi::signal_add_last('server disconnected',         \&netbar_oper_server_disconnected);
Irssi::signal_add_last('server outgoing modify', \&netbar_oper_wire_outgoing);
Irssi::signal_add_first('server incoming', \&netbar_oper_wire_incoming);

for my $signal (
    'channel mode changed',
    'nick mode changed',
    'server nick changed',
    'user mode changed',
    'window item new',
    'window item remove',
    'window item moved',
    'window item server changed',
    'window refnum changed',
    'message notice',
) {
    Irssi::signal_add_last($signal, \&netbar_schedule_refresh);
}
Irssi::signal_add_last("event $_", \&matrix_away_reply) for @matrix_away_events;
Irssi::signal_add_last('away mode changed', \&netbar_signal_away_mode_changed);
Irssi::signal_add_last('setup changed', \&netbar_setup_changed);
Irssi::signal_add_last('setup reread', \&netbar_native_ui_reread);

Irssi::signal_add_first('command layout save', \&netbar_before_layout_save);
Irssi::signal_add_first('command clear', \&netbar_matrix_finish);
Irssi::signal_add_first('command scrollback', \&netbar_matrix_finish);
Irssi::signal_add_first('command window scroll', \&netbar_matrix_finish);
Irssi::signal_add_first('command window hidelevel', \&netbar_matrix_finish);
Irssi::command_bind('matrixundo', \&netbar_command_undo);
Irssi::command_bind('matrixfind', \&netbar_command_find);
for my $signal ('window refnum changed', 'window destroyed',
                'window item moved', 'channel destroyed',
                'server disconnected', 'setup reread') {
    Irssi::signal_add_first($signal, \&netbar_channel_swap_invalidate);
}

Irssi::command_bind('netbars', \&netbar_command_netbars);
Irssi::command_bind('gaway',   \&netbar_command_global_away);
Irssi::command_bind('autoaway', \&netbar_command_autoaway);
Irssi::signal_add_first('command away', \&netbar_command_single_away);
Irssi::command_bind('hide',     \&matrix_command_hide);
Irssi::command_bind('unhide',   \&matrix_command_unhide);
Irssi::command_bind('pin', \&netbar_command_pin);
Irssi::command_bind('unpin', \&netbar_command_unpin);
Irssi::command_bind('collapse', \&netbar_command_collapse);
Irssi::command_bind('expand', \&netbar_command_expand);
Irssi::command_bind('inbox', \&netbar_command_inbox);
Irssi::command_bind('mute',     \&netbar_command_mute);
Irssi::command_bind('unmute',   \&netbar_command_unmute);
Irssi::command_bind('matrixnetnext', \&netbar_command_next_network);
Irssi::command_bind('matrixnavleft',  \&netbar_command_nav_left);
Irssi::command_bind('matrixnavright', \&netbar_command_nav_right);
Irssi::command_bind('matrixnavup',    \&netbar_command_nav_up);
Irssi::command_bind('matrixnavdown',  \&netbar_command_nav_down);
Irssi::command_bind('matrixmouse',    \&netbar_command_mouse);
Irssi::command_bind('matrix',      \&netbar_command_matrix);
Irssi::command_bind('rain',        \&netbar_command_rain);
Irssi::signal_add_first('command join', \&netbar_matrix_command_join_transition);
Irssi::signal_add_first('command j',    \&netbar_matrix_command_join_transition);

Irssi::signal_add_first('send command', \&matrix_private_command);
Irssi::signal_add_first('send text', \&matrix_private_text);
Irssi::signal_add_first('gui key pressed', \&netbar_matrix_input_key_hook);
netbar_mouse_install();
# Replace the default next_window_item action. In Status 1 the command calls
# the native action; on channels/QUERY it cycles between connected networks.
Irssi::command('^bind ^X command MATRIXNETNEXT');

# Irssi names Alt-arrow keys mleft/mright/mup/mdown. Override their default
# split-window actions with navigation matching the visible MATRIX interface.
netbar_install_navigation_bindings();
Irssi::signal_add_first('command bind', \&matrix_external_bind);
Irssi::signal_add_first('command reload', \&matrix_auto_before_reload);
Irssi::signal_add_first('command save', \&matrix_suspend_keys_for_save);
Irssi::signal_add_last('command save', \&matrix_resume_keys_after_save);
Irssi::signal_add_last('setup saved', \&matrix_keys_after_autosave);
Irssi::signal_add_first('gui exit', \&matrix_suspend_keys_for_save);

netbar_remember_active_item();
netbar_apply_standard_bar_choice();
netbar_refresh_all();
netbar_oper_restart_periodic_timer();
netbar_auto_away_restart_timer();
for my $server (Irssi::servers()) {
    netbar_oper_schedule_for_server($server, 2500);
    netbar_away_session_for_server($server, 1)
        if netbar_away_server_is_active($server);
}

sub netbar_module_unload {
    Irssi::signal_remove("event $_", \&matrix_away_reply) for @matrix_away_events;
    Irssi::signal_remove('setup saved', \&matrix_keys_after_autosave);
    Irssi::signal_remove('command bind', \&matrix_external_bind);
    Irssi::signal_remove('command reload', \&matrix_auto_before_reload);
    Irssi::signal_remove('command save', \&matrix_suspend_keys_for_save);
    Irssi::signal_remove('command save', \&matrix_resume_keys_after_save);
    Irssi::signal_remove('gui exit', \&matrix_suspend_keys_for_save);
    Irssi::timeout_remove($matrix_resume_keys_timer) if defined $matrix_resume_keys_timer;
    undef $matrix_resume_keys_timer;
    Irssi::signal_remove('command layout save', \&netbar_before_layout_save);
    Irssi::signal_remove('command clear', \&netbar_matrix_finish);
    Irssi::signal_remove('command scrollback', \&netbar_matrix_finish);
    Irssi::signal_remove('command window scroll', \&netbar_matrix_finish);
    Irssi::signal_remove('command window hidelevel', \&netbar_matrix_finish);
    Irssi::signal_remove('setup reread', \&netbar_native_ui_reread);
    $netbar_sidebar_shutting_down = 1;
    matrix_stop_number_timer();
    undef $netbar_channel_swap_undo;
    Irssi::command_unbind('matrixundo', \&netbar_command_undo);
    Irssi::command_unbind('matrixfind', \&netbar_command_find);
    for my $signal ('window refnum changed', 'window destroyed',
                    'window item moved', 'channel destroyed',
                    'server disconnected', 'setup reread') {
        Irssi::signal_remove($signal, \&netbar_channel_swap_invalidate);
    }

    # Detach every event source before issuing WINDOW/STATUSBAR commands.
    # Those commands synchronously emit focus, item and resize signals; leaving
    # even one MATRIX handler connected lets unload rebuild the split while it
    # is being closed and is the reload-time crash/reentrancy path.
    for my $binding (
        [ 'message public',           \&netbar_signal_channel_message ],
        [ 'message irc action',       \&netbar_signal_channel_action ],
        [ 'message own_public',       \&netbar_auto_away_channel_activity ],
        [ 'message irc own_action',   \&netbar_auto_away_channel_activity ],
        [ 'message own_action',       \&netbar_auto_away_channel_activity ],
        [ 'command window',           \&netbar_window_selection ],
        [ 'send text',                \&netbar_auto_away_send_text_activity ],
        [ 'command me',               \&netbar_auto_away_command_action_activity ],
        [ 'command action',           \&netbar_auto_away_command_action_activity ],
        [ 'print text',               \&netbar_signal_status_print ],
        [ 'window server changed',    \&netbar_status_server_changed ],
        [ 'gui page scrolled',        \&netbar_status_page_scrolled ],
        [ 'window changed',           \&netbar_signal_window_focus_changed ],
        [ 'window changed automatic', \&netbar_signal_window_focus_changed ],
        [ 'window item changed',      \&netbar_signal_window_focus_changed ],
        [ 'gui window resized',       \&netbar_signal_gui_window_resized ],
        [ 'mainwindow resized',       \&netbar_sidebar_fit_before_draw ],
        [ 'channel created',          \&netbar_signal_channel_ready ],
        [ 'channel joined',           \&netbar_signal_channel_ready ],
        [ 'channel destroyed',        \&netbar_signal_channel_gone ],
        [ 'window destroyed',         \&netbar_signal_window_destroyed ],
        [ 'message join',             \&netbar_oper_message_join ],
        [ 'message part',             \&netbar_oper_membership_message ],
        [ 'message kick',             \&netbar_oper_membership_message ],
        [ 'message quit',             \&netbar_oper_membership_message ],
        [ 'message nick',             \&netbar_oper_membership_message ],
        [ 'message nick',             \&netbar_signal_query_nick_changed ],
        [ 'query destroyed',          \&netbar_signal_query_destroyed ],
        [ 'server connected',         \&netbar_oper_server_connected ],
        [ 'server disconnected',      \&netbar_oper_server_disconnected ],
        [ 'server outgoing modify',   \&netbar_oper_wire_outgoing ],
        [ 'server incoming',          \&netbar_oper_wire_incoming ],
        [ 'away mode changed',         \&netbar_signal_away_mode_changed ],
        [ 'setup changed',             \&netbar_setup_changed ],
        [ 'command away',              \&netbar_command_single_away ],
        [ 'command join',              \&netbar_matrix_command_join_transition ],
        [ 'command j',                 \&netbar_matrix_command_join_transition ],
        [ 'send command',              \&matrix_private_command ],
        [ 'send text',                 \&matrix_private_text ],
        [ 'gui key pressed',           \&netbar_matrix_input_key_hook ],
    ) {
        Irssi::signal_remove($binding->[0], $binding->[1]);
    }
    for my $signal (
        'channel mode changed',
        'nick mode changed',
        'server nick changed',
        'user mode changed',
        'window item new',
        'window item remove',
        'window item moved',
        'window item server changed',
        'window refnum changed',
        'message notice',
    ) {
        Irssi::signal_remove($signal, \&netbar_schedule_refresh);
    }
    for my $binding (
        [ 'netbars',        \&netbar_command_netbars ],
        [ 'gaway',          \&netbar_command_global_away ],
        [ 'autoaway',       \&netbar_command_autoaway ],
        [ 'hide',           \&matrix_command_hide ],
        [ 'unhide',         \&matrix_command_unhide ],
        [ 'pin', \&netbar_command_pin ],
        [ 'unpin', \&netbar_command_unpin ],
        [ 'collapse', \&netbar_command_collapse ],
        [ 'expand', \&netbar_command_expand ],
        [ 'inbox', \&netbar_command_inbox ],
        [ 'mute',           \&netbar_command_mute ],
        [ 'unmute',         \&netbar_command_unmute ],
        [ 'matrixnetnext',  \&netbar_command_next_network ],
        [ 'matrixnavleft',  \&netbar_command_nav_left ],
        [ 'matrixnavright', \&netbar_command_nav_right ],
        [ 'matrixnavup',    \&netbar_command_nav_up ],
        [ 'matrixnavdown',  \&netbar_command_nav_down ],
        [ 'matrixmouse',    \&netbar_command_mouse ],
        [ 'matrix',         \&netbar_command_matrix ],
        [ 'rain',           \&netbar_command_rain ],
    ) {
        Irssi::command_unbind($binding->[0], $binding->[1]);
    }

    netbar_matrix_cancel();
    netbar_matrix_input_cancel();
    netbar_matrix_screen_attach_watch_stop();
    netbar_matrix_input_cursor_restore();
    netbar_mouse_uninstall();

    for my $timer (
        $netbar_sidebar_focus_timer,
        $netbar_sidebar_normalise_timer,
        $netbar_sidebar_recovery_timer,
        $netbar_sidebar_width_timer,
    ) {
        Irssi::timeout_remove($timer) if defined $timer;
    }
    $netbar_sidebar_focus_timer = undef;
    $netbar_sidebar_normalise_timer = undef;
    $netbar_sidebar_recovery_timer = undef;
    $netbar_sidebar_width_timer = undef;
    # Always run teardown: the split may already be gone while its persistent
    # statusbar nodes are still enabled.
    netbar_sidebar_teardown(1);

    # Restore the exact navigation bindings which existed before this instance.
    matrix_restore_saved_key_bindings();
    netbar_capture_reload_state();
    %oper_who_wire_queue = ();
    %oper_who_wire_desynced = ();
    %oper_who_last_sent = ();
    $oper_who_sending_identity = '';
    %last_channel_by_network = ();
    %last_item_by_network = ();
    %away_mention_sessions = ();
    %matrix_away_confirmed = ();
    %matrix_away_pending = ();
    %auto_away_servers = ();
    %status_attention_quiet_until_by_network = ();
    $status_attention_suppression_depth = 0;
    %muted_channels = ();
    %mute_candidates = ();
    %timed_mute_until = ();
    %pinned_channels = ();
    %collapsed_networks = ();
    %channel_unread_count = ();

    Irssi::timeout_remove($refresh_timer) if defined $refresh_timer;
    Irssi::timeout_remove($auto_away_timer_tag) if $auto_away_timer_tag;
    Irssi::timeout_remove($oper_periodic_timer_tag) if $oper_periodic_timer_tag;
    undef $refresh_timer;
    undef $auto_away_timer_tag;
    undef $oper_periodic_timer_tag;

    for my $tag (keys %oper_who_timeout_tag) {
        Irssi::timeout_remove($oper_who_timeout_tag{$tag})
            if $oper_who_timeout_tag{$tag};
    }
    for my $tag (keys %oper_join_timer_tag) {
        Irssi::timeout_remove($oper_join_timer_tag{$tag})
            if $oper_join_timer_tag{$tag};
    }

}

1;
}

# ============================================================================
# clients_activity.pl
# ============================================================================
{
# No sidebar consumer. Keep explicit polling preferences and manual MAP commands.
Irssi::settings_add_bool('clients_activity', 'clients_map_background_enabled', 0);
Irssi::settings_add_time('clients_activity', 'clients_map_background_interval', '5min');
my $MAP_TIMEOUT  = 30_000;

# One independent MAP baseline and set of counters per connected server tag.
my %clients_state;
my $periodic_timer_tag;
my $clients_period_ms;
my %clients_setup_timer_tag;

# Keep only protocol ownership across a script reload, never native wrappers,
# callbacks or timer ids. An unfinished stream must reach 017 before a fresh
# collector can accept rows on this exact connection.
sub clients_capture_reload_state {
    my %sessions;
    for my $tag (keys %clients_state) {
        my $state = $clients_state{$tag};
        next unless $state->{map_active} || $state->{manual_map_active}
            || $state->{map_desynced} || $state->{map_passthrough}
            || $state->{map_background_disabled};
        next unless length($state->{connection} // '');
        $sessions{$tag} = { connection => $state->{connection},
            passthrough => $state->{map_passthrough} ? 1 : 0,
            background_disabled => $state->{map_background_disabled} ? 1 : 0,
            unfinished => ($state->{map_active} || $state->{manual_map_active}
                || $state->{map_desynced}) ? 1 : 0 };
    }
    $Irssi::MATRIX_CLIENTS_RELOAD_STATE = keys(%sessions)
        ? { format => 1, sessions => \%sessions } : undef;
}

sub clients_restore_reload_state {
    my $snapshot = $Irssi::MATRIX_CLIENTS_RELOAD_STATE;
    undef $Irssi::MATRIX_CLIENTS_RELOAD_STATE;
    return unless ref($snapshot) eq 'HASH'
        && ($snapshot->{format} // 0) == 1
        && ref($snapshot->{sessions}) eq 'HASH';
    for my $tag (keys %{ $snapshot->{sessions} }) {
        my $saved = $snapshot->{sessions}->{$tag};
        next unless ref($saved) eq 'HASH' && length($saved->{connection} // '');
        my $server = Irssi::server_find_tag($tag);
        next unless $server && $server->{connected}
            && $saved->{connection} eq matrix_connection_identity($server);
        my $state = clients_state_for_server($server, 1);
        if ($state) {
            $state->{map_desynced} = exists($saved->{unfinished}) ? $saved->{unfinished} : 1;
            $state->{map_passthrough} = $saved->{passthrough} ? 1 : 0;
            $state->{map_background_disabled} = $saved->{background_disabled} ? 1 : 0;
        }
    }
}


sub clients_background_interval_ms {
    my $milliseconds = Irssi::settings_get_time(
        'clients_map_background_interval'
    );
    $milliseconds = 300_000 if !defined($milliseconds) || $milliseconds < 60_000;
    $milliseconds = 3_600_000 if $milliseconds > 3_600_000;
    return int($milliseconds);
}

sub clients_restart_periodic_timer {
    my $enabled = Irssi::settings_get_bool('clients_map_background_enabled');
    my $interval = clients_background_interval_ms();
    return if $enabled && $periodic_timer_tag && $clients_period_ms == $interval;
    $clients_period_ms = $interval;
    if ($periodic_timer_tag) {
        Irssi::timeout_remove($periodic_timer_tag);
        undef $periodic_timer_tag;
    }
    return unless $enabled;

    $periodic_timer_tag = Irssi::timeout_add(
        $interval,
        'clients_periodic_map',
        0,
    );
}

sub clients_note_map_failure {
    my ($state) = @_;
    return unless $state;

    my $failures = int($state->{map_failures} // 0) + 1;
    $failures = 6 if $failures > 6;
    $state->{map_failures} = $failures;

    my $seconds = 60 * (2 ** ($failures - 1));
    $seconds = 3600 if $seconds > 3600;
    $state->{map_backoff_until} = time() + $seconds;
}

sub clients_server_tag {
    my ($server) = @_;
    return '' unless $server;
    return defined($server->{tag}) ? $server->{tag} : '';
}

sub clients_network_name {
    my ($server) = @_;
    return '' unless $server;

    return netbar_network_name_for_server($server);
}

sub clients_server_is_mappable {
    my ($server) = @_;

    # MAP is attempted on every connected network. Some IRCds allow it for
    # ordinary users, while others may reject it. Unsupported commands disable
    # collection on that connection; ambiguous streams cannot feed counters.
    return matrix_connection_is_current($server);
}

sub clients_state_for_server {
    my ($server, $create) = @_;
    return undef unless $server;

    my $tag = clients_server_tag($server);
    return undef if $tag eq '';

    my $connection = matrix_connection_identity($server);
    if ($clients_state{$tag}
        && ($clients_state{$tag}->{connection} // '') ne $connection) {
        my $old = delete $clients_state{$tag};
        for my $field (qw(map_timeout_tag manual_map_timeout_tag pending_manual_timer_tag)) {
            Irssi::timeout_remove($old->{$field}) if $old->{$field};
        }
        my $setup_timer = delete $clients_setup_timer_tag{$tag};
        Irssi::timeout_remove($setup_timer) if $setup_timer;
    }

    if ($create && !exists $clients_state{$tag}) {
        $clients_state{$tag} = {
            tag               => $tag,
            connection        => $connection,
            network           => clients_network_name($server),
            users_total       => -1,
            connections       => 0,
            quits             => 0,
            map_active        => 0,
            map_desynced      => 0,
            map_failures      => 0,
            map_backoff_until => 0,
            map_sum           => 0,
            map_lines         => 0,
            map_current       => {},
            map_previous      => {},
            have_previous_map => 0,
            map_timeout_tag        => 0,
            manual_map_active      => 0,
            manual_map_timeout_tag => 0,
            pending_manual_timer_tag => 0,
            manual_map_pending_raw => '',
        };
    }

    my $state = $clients_state{$tag};
    if ($state) {
        $state->{network} = clients_network_name($server);
    }
    return $state;
}

sub clients_active_server {
    my $window = Irssi::active_win();
    if ($window) {
        my $item = $window->{active};
        return $item->{server} if $item && $item->{server};
        return $window->{active_server} if $window->{active_server};
    }

    my $server = eval { Irssi::active_server() };
    return $server if $server;

    return undef;
}

sub clients_map_payload {
    my ($data) = @_;
    return '' unless defined $data;

    $data =~ s/^\S+\s+//;
    $data =~ s/^://;
    return $data;
}

# Manual MAP replies are printed explicitly into Status window 1. Relying on
# Irssi's native numeric renderer after sending MAP with send_raw() is not
# portable: some builds display 015/017/018 only when their own /MAP command
# created the request context. Printing here also guarantees that the same
# callbacks which hide automatic snapshots cannot accidentally hide a manual
# request.
sub clients_print_manual_map_line {
    my ($server, $data) = @_;

    my $line = clients_map_payload($data);
    return if !defined($line) || $line eq '';
    $line = matrix_decode_valid_utf8($line);

    $line =~ s/[\x00-\x08\x0b\x0c\x0e-\x1f\x7f-\x9f]//g;
    $line =~ s/%/%%/g;

    my $window = eval { Irssi::window_find_refnum(1) };
    if ($window) {
        $window->print($line, Irssi::MSGLEVEL_CRAP());
    }
    else {
        Irssi::print($line, Irssi::MSGLEVEL_CRAP());
    }
}

sub clients_clear_active_map {
    my ($state) = @_;
    return unless $state;

    $state->{map_active}  = 0;
    $state->{map_sum}     = 0;
    $state->{map_lines}   = 0;
    $state->{map_current} = {};
}

# Once a timed-out stream overlaps a new manual request, its numerics cannot
# safely feed counters again on this connection. Keep manual MAP usable, but
# leave ALL MAP output visible and suspend automatic collection until reconnect.
sub clients_map_enter_passthrough {
    my ($state) = @_;
    return unless $state;
    for my $key (qw(map_timeout_tag manual_map_timeout_tag pending_manual_timer_tag)) {
        Irssi::timeout_remove($state->{$key}) if $state->{$key};
        $state->{$key} = 0;
    }
    clients_clear_active_map($state);
    $state->{manual_map_active} = 0;
    $state->{map_passthrough} = 1;
    $state->{map_background_disabled} = 1;
    $state->{map_desynced} = 0;
    $state->{manual_map_pending_raw} = '';
}

sub clients_map_timeout {
    my ($tag) = @_;
    my $state = $clients_state{$tag};
    return unless $state;

    $state->{map_timeout_tag} = 0;
    return unless $state->{map_active};

    clients_clear_active_map($state);
    clients_note_map_failure($state);
    # After a timeout we no longer know where the old numeric stream ends.
    # Fail closed: do not correlate another MAP until an eventual 017 gives us
    # a clean boundary, or reconnect replaces this per-server state entirely.
    $state->{map_desynced} = 1;

    if ($state->{pending_manual_timer_tag}) {
        Irssi::timeout_remove($state->{pending_manual_timer_tag});
        $state->{pending_manual_timer_tag} = 0;
    }
    if (length($state->{manual_map_pending_raw} // '')) {
        my $raw = $state->{manual_map_pending_raw};
        clients_map_enter_passthrough($state);
        Irssi::print(
            'MAP: background request timed out; running manual MAP with automatic tracking disabled until reconnect. Late MAP replies remain visible.',
            Irssi::MSGLEVEL_CLIENTNOTICE(),
        );
        my $server = Irssi::server_find_tag($tag);
        $server->send_raw($raw) if $server && $server->{connected};
    }
}

sub clients_manual_map_timeout {
    my ($tag) = @_;
    my $state = $clients_state{$tag};
    return unless $state;

    $state->{manual_map_timeout_tag} = 0;
    return unless $state->{manual_map_active};
    $state->{manual_map_active} = 0;
    $state->{map_desynced} = 1;

    if ($state->{pending_manual_timer_tag}) {
        Irssi::timeout_remove($state->{pending_manual_timer_tag});
        $state->{pending_manual_timer_tag} = 0;
    }
    my $cancelled = length($state->{manual_map_pending_raw} // '');
    $state->{manual_map_pending_raw} = '';
    Irssi::print(
        'MAP: request timed out; MATRIX MAP tracking is paused until the server closes the old MAP reply or reconnect.'
        . ($cancelled ? ' Queued manual MAP cancelled. Retry after the previous reply finishes or reconnect.' : ''),
        Irssi::MSGLEVEL_CLIENTNOTICE(),
    );
}

sub clients_mark_manual_map {
    my ($server) = @_;
    return undef unless $server && $server->{connected};

    my $state = clients_state_for_server($server, 1);
    return undef unless $state;

    if ($state->{manual_map_timeout_tag}) {
        Irssi::timeout_remove($state->{manual_map_timeout_tag});
        $state->{manual_map_timeout_tag} = 0;
    }

    $state->{manual_map_active} = 1;
    $state->{manual_map_timeout_tag} = Irssi::timeout_add_once(
        $MAP_TIMEOUT,
        'clients_manual_map_timeout',
        $state->{tag},
    );

    return $state;
}

# Used only for a manual command which had to wait for an already-running quiet
# snapshot. Immediate interactive /MAP commands are sent once by Irssi's native
# command handler; this fallback sends the queued raw command after the hidden
# request has ended.
sub clients_start_manual_map {
    my ($server, $raw) = @_;
    return unless $server && $server->{connected};
    return unless defined($raw) && $raw =~ /^MAP(?:\s|$)/i;
    return unless clients_mark_manual_map($server);

    $server->send_raw($raw);
}

sub clients_run_pending_manual_map {
    my ($tag) = @_;
    my $state = $clients_state{$tag};
    return unless $state;
    return if $state->{map_desynced}
        || $state->{map_active}
        || $state->{manual_map_active};

    my $raw = $state->{manual_map_pending_raw} // '';
    $state->{manual_map_pending_raw} = '';
    return if $raw eq '';

    my $server = Irssi::server_find_tag($tag);
    clients_start_manual_map($server, $raw) if $server;
}

sub clients_run_pending_manual_map_delayed {
    my ($tag) = @_;
    my $state = $clients_state{$tag};
    $state->{pending_manual_timer_tag} = 0 if $state;
    return if $matrix_unloading;
    clients_run_pending_manual_map($tag);
}

sub clients_schedule_pending_manual_map {
    my ($state) = @_;
    return unless $state && length($state->{manual_map_pending_raw} // '');
    Irssi::timeout_remove($state->{pending_manual_timer_tag})
        if $state->{pending_manual_timer_tag};
    $state->{pending_manual_timer_tag} = Irssi::timeout_add_once(
        50,
        'clients_run_pending_manual_map_delayed',
        $state->{tag},
    );
}

sub clients_queue_or_start_manual_map {
    my ($server, $raw) = @_;
    return 1 unless $server && $server->{connected};

    my $state = clients_state_for_server($server, 1);
    return 1 unless $state;

    return 0 if $state->{map_passthrough};
    if ($state->{map_desynced}) {
        clients_map_enter_passthrough($state);
        return 0;
    }

    if ($state->{map_active} || $state->{manual_map_active} || $state->{pending_manual_timer_tag}) {
        # Serialize manual requests behind any MAP stream already owned by
        # MATRIX. A single pending slot is enough; a newer explicit /MAP
        # replaces an older queued one instead of creating overlapping streams.
        $state->{manual_map_pending_raw} = $raw;
        return 1;
    }

    # Mark the request before Irssi's original /MAP handler sends it. Returning
    # zero tells the caller not to stop the command signal.
    clients_mark_manual_map($server);
    return 0;
}

sub clients_cmd_manual_map {
    my ($data, $server, $window_item) = @_;
    $data = '' unless defined $data;

    # /COMMAND handlers receive only the arguments, without the command name.
    # Strip line breaks defensively before constructing the raw IRC command.
    $data =~ s/[\r\n].*\z//s;
    $data =~ s/^\s+|\s+$//g;

    $server ||= clients_active_server();

    # This callback runs before Irssi's original /MAP handler. For an immediate
    # request it only marks the reply as manual and lets the native handler send
    # exactly one command. If a quiet snapshot is still running, it queues the
    # request and stops the native handler until that snapshot has finished.
    if (!$server || !$server->{connected}) {
        Irssi::signal_stop();
        Irssi::print(
            'MAP: no active server connection.',
            Irssi::MSGLEVEL_CLIENTERROR(),
        );
        return;
    }

    my $state = clients_state_for_server($server, 1);
    # An ambiguous timeout (including an unlabelled generic 481) must not
    # permanently lock the user's command. Drop counter ownership first.
    if ($state && $state->{map_desynced}) {
        Irssi::print('MAP: previous reply is incomplete; automatic tracking disabled until reconnect. Manual and late MAP replies remain visible.',
            Irssi::MSGLEVEL_CLIENTNOTICE());
    }

    my $raw = 'MAP';
    $raw .= ' ' . $data if $data ne '';
    my $queued = clients_queue_or_start_manual_map($server, $raw);
    Irssi::signal_stop() if $queued;
}

sub clients_event_map_start {
    my ($server, $data) = @_;
    my $state = clients_state_for_server($server, 0);
    return unless $state;
    if ($state->{map_passthrough}) {
        clients_print_manual_map_line($server, $data);
        Irssi::signal_stop();
        return;
    }
    return if $state->{map_desynced};

    # Print a manually entered /MAP ourselves and stop the numeric so output is
    # deterministic on every Irssi build. Automatic snapshots remain hidden.
    if ($state->{manual_map_active}) {
        clients_print_manual_map_line($server, $data);
        Irssi::signal_stop();
        return;
    }
    return unless $state->{map_active};

    $state->{map_sum}     = 0;
    $state->{map_lines}   = 0;
    $state->{map_current} = {};

    Irssi::signal_stop();
}

sub clients_event_map_line {
    my ($server, $data) = @_;
    my $state = clients_state_for_server($server, 0);
    return unless $state;
    if ($state->{map_passthrough}) {
        clients_print_manual_map_line($server, $data);
        Irssi::signal_stop();
        return;
    }
    return if $state->{map_desynced};

    # Manual output is printed explicitly into Status 1. Only the script's own
    # snapshot is parsed for counters and suppressed without printing.
    if ($state->{manual_map_active}) {
        clients_print_manual_map_line($server, $data);
        Irssi::signal_stop();
        return;
    }
    return unless $state->{map_active};

    my $line = clients_map_payload($data);
    if ($line =~ /(?:^|\s)(\d+)\s+(\S+)\s+(\S+)\s*$/) {
        my ($users, $sid) = ($1, $2);
        # Last row wins for each SID, including corrections to its count.
        my $rows = ($state->{map_current} ||= {});
        $state->{map_lines}++ unless exists $rows->{$sid};
        $state->{map_sum} += int($users) - ($rows->{$sid} // 0);
        $rows->{$sid} = int($users);
    }
    else {
        $state->{map_invalid} = 1;
    }
    Irssi::signal_stop();
}

sub clients_calculate_map_activity {
    my ($state) = @_;
    return unless $state && $state->{have_previous_map};

    my $map_in  = 0;
    my $map_out = 0;
    my $current = $state->{map_current};
    my $previous = $state->{map_previous};

    $state->{topology_changed} = scalar(keys %$current) != scalar(keys %$previous)
        || (grep { !exists $previous->{$_} } keys %$current) ? 1 : 0;
    for my $sid (keys %$current) {
        next unless exists $previous->{$sid};
        my $delta = $current->{$sid} - $previous->{$sid};

        if ($delta > 0) {
            $map_in += $delta;
        }
        elsif ($delta < 0) {
            $map_out += -$delta;
        }
    }

    $state->{connections} += $map_in;
    $state->{quits}       += $map_out;
}

sub clients_event_map_end {
    my ($server, $data) = @_;
    my $state = clients_state_for_server($server, 0);
    return unless $state;
    if ($state->{map_passthrough}) {
        clients_print_manual_map_line($server, $data);
        Irssi::signal_stop();
        return;
    }

    if ($state->{map_desynced}) {
        # The first observed end-of-MAP after a timeout is a synchronization
        # boundary only. Leave it visible/native and resume tracking afterwards.
        $state->{map_desynced} = 0;
        clients_schedule_pending_manual_map($state);
        return;
    }

    if ($state->{manual_map_active}) {
        clients_print_manual_map_line($server, $data);

        if ($state->{manual_map_timeout_tag}) {
            Irssi::timeout_remove($state->{manual_map_timeout_tag});
            $state->{manual_map_timeout_tag} = 0;
        }
        $state->{manual_map_active} = 0;

        # We printed the complete manual result ourselves, so suppress the raw
        # numeric to avoid duplicate lines on builds which would also render it.
        Irssi::signal_stop();
        clients_schedule_pending_manual_map($state);
        return;
    }

    return unless $state->{map_active};

    if ($state->{map_timeout_tag}) {
        Irssi::timeout_remove($state->{map_timeout_tag});
        $state->{map_timeout_tag} = 0;
    }

    if ($state->{map_lines} > 0 && !$state->{map_invalid}) {
        $state->{users_total} = $state->{map_sum};
        $state->{map_valid_at} = time();
        $state->{map_stale} = 0;
        $state->{map_failures} = 0;
        $state->{map_backoff_until} = 0;
        clients_calculate_map_activity($state);

        $state->{map_previous} = { %{ $state->{map_current} } };
        $state->{have_previous_map} = 1;
    }
    else {
        # An empty or unrecognised snapshot cannot seed the counters.
        # Avoid another request on every focus change.
        $state->{map_stale} = 1;
        clients_note_map_failure($state);
    }

    clients_clear_active_map($state);
    Irssi::signal_stop();

    # If the user requested /MAP while this background snapshot was running,
    # show it now that the hidden request has completed.
    clients_schedule_pending_manual_map($state);
}

sub clients_event_map_error {
    my ($server, $data) = @_;
    # 421/461 carry the rejected command. A generic 481 has no command
    # identity and may belong to OPER/REHASH/etc.; never claim it as MAP's end.
    return unless defined($data) && $data =~ /^\S+\s+MAP(?:\s|$)/i;
    my $state = clients_state_for_server($server, 0);
    return unless $state && !$state->{map_passthrough};
    return unless $state->{map_active} || $state->{manual_map_active} || $state->{map_desynced};
    my $unknown = (Irssi::signal_get_emitted() // '') eq 'event 421';
    my $background = $state->{map_active};
    for my $key (qw(map_timeout_tag manual_map_timeout_tag)) {
        Irssi::timeout_remove($state->{$key}) if $state->{$key};
        $state->{$key} = 0;
    }
    clients_clear_active_map($state);
    $state->{manual_map_active} = 0;
    $state->{map_desynced} = 0;
    if ($unknown) {
        $state->{map_background_disabled} = 1;
        Irssi::print('MATRIX: MAP unavailable (421). Use /clientsmap for a manual retry.');
    }
    elsif ($background) {
        clients_note_map_failure($state);
    }
    clients_schedule_pending_manual_map($state);
    # Leave the error visible via Irssi's normal numeric renderer.
}

sub clients_request_map_for_server {
    my ($server) = @_;
    return unless clients_server_is_mappable($server);

    my $state = clients_state_for_server($server, 1);
    return unless $state;
    return if $state->{map_background_disabled} || $state->{map_passthrough};
    return if $state->{map_desynced};
    return if ($state->{map_backoff_until} || 0) > time();
    return if $state->{map_active};
    return if $state->{manual_map_active};
    return if length($state->{manual_map_pending_raw} // '');

    $state->{map_active}  = 1;
    $state->{map_invalid} = 0;
    $state->{map_sum}     = 0;
    $state->{map_lines}   = 0;
    $state->{map_current} = {};

    if ($state->{map_timeout_tag}) {
        Irssi::timeout_remove($state->{map_timeout_tag});
    }

    $state->{map_timeout_tag} = Irssi::timeout_add_once(
        $MAP_TIMEOUT,
        'clients_map_timeout',
        $state->{tag},
    );

    $server->send_raw('MAP * s');
}

sub clients_request_all_maps {
    for my $server (Irssi::servers()) {
        clients_request_map_for_server($server);
    }
}

sub clients_periodic_map {
    return unless Irssi::settings_get_bool('clients_map_background_enabled');
    clients_request_all_maps();
}

sub clients_delayed_setup {
    my ($server_tag) = @_;
    delete $clients_setup_timer_tag{$server_tag};
    return if $matrix_unloading;
    return unless Irssi::settings_get_bool('clients_map_background_enabled');
    my $server = Irssi::server_find_tag($server_tag);
    my $state = $server ? clients_state_for_server($server, 0) : undef;
    return if $state && $state->{users_total} >= 0;
    clients_request_map_for_server($server) if $server;
}

sub clients_schedule_setup {
    return if $matrix_unloading;
    my ($server) = @_;
    return unless Irssi::settings_get_bool('clients_map_background_enabled');
    return unless clients_server_is_mappable($server);

    my $tag = clients_server_tag($server);
    return if $tag eq '';
    clients_state_for_server($server, 1);
    Irssi::timeout_remove($clients_setup_timer_tag{$tag})
        if $clients_setup_timer_tag{$tag};
    $clients_setup_timer_tag{$tag} = Irssi::timeout_add_once(
        3000,
        'clients_delayed_setup',
        $tag,
    );
}

sub clients_server_connected {
    my ($server) = @_;
    clients_schedule_setup($server);
}

sub clients_server_disconnected {
    my ($server) = @_;
    my $tag = clients_server_tag($server);
    return if $tag eq '' || !exists $clients_state{$tag};

    my $state = $clients_state{$tag};
    Irssi::timeout_remove($state->{map_timeout_tag})
        if $state->{map_timeout_tag};
    Irssi::timeout_remove($state->{manual_map_timeout_tag})
        if $state->{manual_map_timeout_tag};
    Irssi::timeout_remove($state->{pending_manual_timer_tag})
        if $state->{pending_manual_timer_tag};
    Irssi::timeout_remove($clients_setup_timer_tag{$tag})
        if $clients_setup_timer_tag{$tag};
    delete $clients_setup_timer_tag{$tag};
    delete $clients_state{$tag};
}

sub clients_active_context_changed {
    return unless Irssi::settings_get_bool('clients_map_background_enabled');

    # If this network has no snapshot yet, request it immediately on first view.
    my $server = clients_active_server();
    my $state = clients_state_for_server($server, 0);
    if ($server && (!$state || $state->{users_total} < 0)) {
        clients_request_map_for_server($server);
    }
}

sub clients_reset_state {
    my ($state) = @_;
    return unless $state;

    $state->{topology_changed} = 0;
    $state->{connections}       = 0;
    $state->{quits}             = 0;
    $state->{have_previous_map} = 0;
    $state->{map_previous}      = {};
}

sub clients_cmd_clientsreset {
    my ($data) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;

    if (lc($data) eq 'all') {
        clients_reset_state($_) for values %clients_state;
        clients_request_all_maps();
        Irssi::print(
            'clients_activity: reset counters for all connected networks',
            Irssi::MSGLEVEL_CLIENTCRAP()
        );
    }
    else {
        my $server = clients_active_server();
        my $state = clients_state_for_server($server, 1);
        clients_reset_state($state);
        clients_request_map_for_server($server) if $server;

        my $network = $state ? ($state->{network} || $state->{tag}) : 'active network';
        Irssi::print(
            "clients_activity: reset counters for $network",
            Irssi::MSGLEVEL_CLIENTCRAP()
        );
    }

}

sub clients_cmd_clientsmap {
    my ($data) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;

    my @servers = lc($data) eq 'all' ? Irssi::servers() : (clients_active_server());
    for my $srv (@servers) {
        next unless $srv && clients_server_is_mappable($srv);
        my $state = clients_state_for_server($srv, 1) or next;
        next if $state->{map_desynced} || $state->{map_passthrough}
             || $state->{map_active} || $state->{manual_map_active};
        if ($state->{map_stale} && $state->{map_valid_at}) {
            Irssi::print('MATRIX: ' . $state->{tag} . ' last complete MAP is '
                . int(time() - $state->{map_valid_at}) . ' s old (~).');
        }
        $state->{map_background_disabled} = 0;
        $state->{map_backoff_until} = 0;
        clients_request_map_for_server($srv);
    }
}

clients_restore_reload_state();

Irssi::signal_add_first('event 018', 'clients_event_map_start');
Irssi::signal_add_first('event 015', 'clients_event_map_line');
Irssi::signal_add_first('event 017', 'clients_event_map_end');
Irssi::signal_add_first('event 421', 'clients_event_map_error');
Irssi::signal_add_first('event 461', 'clients_event_map_error');

# Observe interactive /MAP before Irssi's native handler. Do not add another
# normal command binding: the built-in MAP handler is already registered and a
# second normal binding would send the request twice. Automatic snapshots use
# send_raw() and therefore never enter this command signal.
Irssi::signal_add_first('command map', 'clients_cmd_manual_map');

Irssi::signal_add('server connected',    'clients_server_connected');
Irssi::signal_add('server disconnected', 'clients_server_disconnected');
Irssi::signal_add_last('setup changed',  'clients_restart_periodic_timer');

for my $signal (
    'window changed',
    'window changed automatic',
    'window item changed',
    'window item server changed',
) {
    Irssi::signal_add_last($signal, 'clients_active_context_changed');
}

Irssi::command_bind('clientsreset', 'clients_cmd_clientsreset');
Irssi::command_bind('clientsmap',   'clients_cmd_clientsmap');

clients_restart_periodic_timer();

for my $server (Irssi::servers()) {
    clients_schedule_setup($server);
}

sub clients_module_unload {
    clients_capture_reload_state();
    for my $binding (
        [ 'event 018',                'clients_event_map_start' ],
        [ 'event 015',                'clients_event_map_line' ],
        [ 'event 017',                'clients_event_map_end' ],
        [ 'event 421',                'clients_event_map_error' ],
        [ 'event 461',                'clients_event_map_error' ],
        [ 'command map',              'clients_cmd_manual_map' ],
        [ 'server connected',         'clients_server_connected' ],
        [ 'server disconnected',      'clients_server_disconnected' ],
        [ 'setup changed',            'clients_restart_periodic_timer' ],
        [ 'window changed',           'clients_active_context_changed' ],
        [ 'window changed automatic', 'clients_active_context_changed' ],
        [ 'window item changed',      'clients_active_context_changed' ],
        [ 'window item server changed','clients_active_context_changed' ],
    ) {
        Irssi::signal_remove($binding->[0], $binding->[1]);
    }
    Irssi::command_unbind('clientsreset', 'clients_cmd_clientsreset');
    Irssi::command_unbind('clientsmap',   'clients_cmd_clientsmap');

    Irssi::timeout_remove($periodic_timer_tag) if $periodic_timer_tag;
    undef $periodic_timer_tag;

    for my $timer (values %clients_setup_timer_tag) {
        Irssi::timeout_remove($timer) if $timer;
    }
    %clients_setup_timer_tag = ();

    for my $state (values %clients_state) {
        Irssi::timeout_remove($state->{map_timeout_tag})
            if $state->{map_timeout_tag};
        Irssi::timeout_remove($state->{manual_map_timeout_tag})
            if $state->{manual_map_timeout_tag};
        Irssi::timeout_remove($state->{pending_manual_timer_tag})
            if $state->{pending_manual_timer_tag};
    }

    Irssi::command('^redraw');
}

1;
}

# =============================================================================
# Embedded nicklist.pl component
# Original concept/code: Wouter Coekaerts, GPLv2, nicklist 0.4.6.
# Integrated and hardened for the single-file matrix script. The component keeps
# SCREEN/FIFO output, the user's monochrome nick colours and /NICKLIST commands.
# =============================================================================
{
my ($NICKLIST_OFF, $NICKLIST_SCREEN, $NICKLIST_FIFO) = (0, 1, 2);
my ($NICKLIST_MODE_OP, $NICKLIST_MODE_HALFOP,
    $NICKLIST_MODE_VOICE, $NICKLIST_MODE_NORMAL) = (0, 1, 2, 3);

my $nicklist_mode = $NICKLIST_OFF;
sub matrix_menu_nicklist_mode {
    return $nicklist_mode == $NICKLIST_SCREEN ? 'screen' : $nicklist_mode == $NICKLIST_FIFO ? 'fifo' : 'off';
}
my $nicklist_fifo_prev_width = 0;
my $nicklist_prev_lines = 0;
my $nicklist_scroll_pos = 0;
my $nicklist_channel_key = ''; # data only; no retained buffer/line references
my $nicklist_cursor_line = 0;
my $nicklist_need_redraw = 0;
my $nicklist_screen_resizing = 0;
my $nicklist_active_channel;
my $nicklist_rebuild_timer;
my @nicklist_entries;

my $nicklist_screen_prefix = '';
my @nicklist_mode_prefixes = (
    "\033[1;37m@\033[m",
    "\033[90m%\033[m",
    "\033[90m+\033[m",
    "\033[90m \033[m",
);
my $nicklist_irssi_width = 0;
my $nicklist_full_width = 0;
my $nicklist_buttons;
my $nicklist_step = 10;
my $nicklist_height = 24;
my ($nicklist_find, $nicklist_found) = ('', '');
my %nicklist_activity;
my %nicklist_by_id; # Perl rows only. Never retain a NICK_REC across callbacks.
my $nicklist_speaker_id = '';
my @nicklist_hits;
my $nicklist_sort = 'rank';

sub nicklist_note_speaker {
    my ($ch, $nick) = @_;
    return if $nicklist_mode == $NICKLIST_OFF || !length($nick // '');
    my $n = eval { $ch->nick_find($nick) } or return;
    my $key = netbar_channel_key($ch->{server}, $ch->{name});
    my $id = $n->{_irssi} or return;
    my $recent = $nicklist_activity{$key} ||= [];
    return if @$recent && $recent->[0] eq $id;
    @$recent = ($id, grep { $_ ne $id } @$recent);
    pop @$recent if @$recent > 64;
    return unless $key eq $nicklist_channel_key;
    # Constant-time speaker lookup in rank mode. While a search is active
    # keep its result in place. In activity mode move only the selected row.
    my $old = $nicklist_by_id{$nicklist_speaker_id};
    my $new = $nicklist_by_id{$id};
    return unless $new;
    # A previously off-screen speaker may now have a live Mixed colour.
    delete $new->{initial_ansi};
    if ($old) {
        $old->{speaker} = 0;
        nicklist_calc_entry_text($old);
    }
    $new->{speaker} = 1;
    $nicklist_speaker_id = $id;
    nicklist_calc_entry_text($new);
    if ($nicklist_sort eq 'activity' && !length($nicklist_found) && $new->{index} > 0) {
        my $pos = $new->{index};
        unshift @nicklist_entries, splice(@nicklist_entries, $pos, 1);
        $nicklist_entries[$_]->{index} = $_ for 0 .. $pos;
    }
    nicklist_need_redraw();
}

sub nicklist_channel_gone {
    my ($channel) = @_;
    return unless $channel && $channel->{server};
    delete $nicklist_activity{netbar_channel_key($channel->{server}, $channel->{name})};
}

sub nicklist_reset_find {
    $nicklist_find = $nicklist_found = '';
}

sub nicklist_command_find {
    my ($term) = @_;
    $term = matrix_terminal_plain_text($term // '');
    $term =~ s/^\s+|\s+$//g;
    my $ch = nicklist_current_channel();
    return netbar_navigation_notice('MATRIX: Open a channel and enable /nicklist screen or fifo.')
        if !$ch || !$nicklist_mode;
    # Rank order stays valid between membership updates. Activity order
    # can change while a search is pinned, so refresh it before matching.
    nicklist_make() if defined($nicklist_rebuild_timer) || !$nicklist_active_channel
        || ($nicklist_active_channel->{_irssi}//'') ne ($ch->{_irssi}//'')
        || $nicklist_channel_key ne netbar_channel_key($ch->{server},$ch->{name})
        || $nicklist_sort eq 'activity' || !@nicklist_entries;
    if (!length $term) {
        delete $nicklist_by_id{$nicklist_found}{text} if $nicklist_by_id{$nicklist_found};
        nicklist_reset_find();
        $nicklist_scroll_pos = 0;
        return nicklist_need_redraw();
    }
    my $fold = matrix_irc_casefold($ch->{server}, $term);
    my (@exact, @part);
    for my $p (0 .. $#nicklist_entries) {
        my $name = $nicklist_entries[$p]{nick};
        $name = matrix_decode_valid_utf8($name) if $name =~ /[^\x00-\x7f]/;
        my $f = matrix_irc_casefold($ch->{server}, $name);
        push @exact, $p if $f eq $fold;
        push @part, $p if $f ne $fold && index($f, $fold) >= 0;
    }
    my @matches = (@exact, @part);
    return netbar_navigation_notice('MATRIX: No matching nick in this channel.') unless @matches;
    my $pos = $matches[0];
    if ($fold eq $nicklist_find) {
        for my $i (0 .. $#matches) {
            if ($nicklist_entries[$matches[$i]]->{id} eq $nicklist_found) {
                $pos = $matches[($i+1) % @matches];
                last;
            }
        }
    }
    delete $nicklist_by_id{$nicklist_found}{text} if $nicklist_by_id{$nicklist_found};
    $nicklist_find = $fold;
    $nicklist_found = $nicklist_entries[$pos]->{id};
    delete $nicklist_entries[$pos]{text};
    $nicklist_scroll_pos = $pos - int(($nicklist_height - 2) / 2);
    nicklist_need_redraw();
}

sub nicklist_command_sort {
    my $choice = lc($_[0] // '');
    $choice =~ s/^\s+|\s+$//g;
    return netbar_navigation_notice("MATRIX: /nicklist sort rank|activity (current $nicklist_sort)")
        unless $choice =~ /\A(?:rank|activity)\z/;
    matrix_setting_str('matrix_nick_sort', $choice);
    $nicklist_sort = $choice;
    $nicklist_scroll_pos = 0;
    nicklist_reset_find();
    nicklist_make();
}

# Cancel even if the server immediately reuses a nick and a native address.
sub matrix_nick_cancel_stale {
    my ($ch,$rec) = @_;
    return unless $rec && defined $rec->{_irssi};
    if ($matrix_nick_menu && $matrix_nick_menu->{chat_key} eq $rec->{_irssi}) {
        undef $matrix_nick_menu;
        netbar_schedule_refresh() unless $matrix_unloading;
    }
    matrix_cancel_pressed_nick($rec->{_irssi});
}
sub matrix_can_kick {
    my ($ch,$nick) = @_;
    return 0 unless $ch && $ch->{joined} && $ch->{server} && $ch->{server}{connected};
    return 0 unless $ch->{chanop} || ($ch->{ownnick} && $ch->{ownnick}{op});
    return matrix_irc_casefold($ch->{server},$nick) ne matrix_irc_casefold($ch->{server},$ch->{server}{nick});
}
# A displayed change always has a fixed direction, even if a MODE arrives
# after the menu was opened. Never flip a pending grant into a removal.
my %matrix_member_modes = (
    op      => ['Op',      '+o', 'op',    0],
    deop    => ['Deop',    '-o', 'op',    1],
    voice   => ['Voice',   '+v', 'voice', 0],
    devoice => ['Devoice', '-v', 'voice', 1],
);
sub matrix_member_mode_allowed {
    my ($ch,$n,$op) = @_;
    my $mode = $matrix_member_modes{$op} or return 0;
    return matrix_can_kick($ch,$n->{nick}) && ($n->{$mode->[2]} ? 1 : 0) == $mode->[3];
}
# Irssi's -network ignore selector matches the connection tag. Two open
# sessions on the same chatnet can have different tags (IRCnet / IRCnet2).
# Only change the simple, exact nick mask on this connection. Leave global,
# channel-specific and other host masks alone. Do not copy rules into a cache.
my @matrix_ignore_filters = (
    ['MSGS',    'Private messages', Irssi::MSGLEVEL_MSGS()],
    ['PUBLIC',  'Channel text',     Irssi::MSGLEVEL_PUBLIC()],
    ['NOTICES', 'Notices',          Irssi::MSGLEVEL_NOTICES()],
    ['CTCPS',   'CTCP',             Irssi::MSGLEVEL_CTCPS()],
    ['ACTIONS', 'Actions (/me)',    Irssi::MSGLEVEL_ACTIONS()],
);
sub matrix_ignore_state {
    my ($s,$nick) = @_;
    my $net = $s->{tag} // '';
    return unless $net =~ /\A[A-Za-z0-9_.:+][A-Za-z0-9_.:+-]*\z/;
    my $mask = $nick . '!*@*';
    my $level;
    my @rules = eval { Irssi::ignores() };
    return if $@;
    for my $r (@rules) {
        next unless lc($r->{servertag} // '') eq lc($net)
            && lc($r->{mask} // '') eq lc($mask);
        next if @{$r->{channels} || []};
        return if defined($level) || $r->{exception} || $r->{regexp}
            || $r->{fullword} || length($r->{pattern} // '');
        $mask = $r->{mask};
        $level = $r->{level};
    }
    return {network=>$net, mask=>$mask, levels=>$level // 0};
}
sub matrix_ignore_choices {
    my ($state) = @_;
    my $levels = $state->{levels};
    my @options;
    for my $filter (@matrix_ignore_filters) {
        my ($id,$label,$bit) = @$filter;
        my $active = $levels & $bit;
        push @options, [($active ? '-' : '+').$id, $label,
            ($active ? '[x] ' : '[ ] ').$label, $active ? '%G' : '%W'];
    }
    push @options, ['+ALL','Everything','Ignore all...','%R']
        unless ($levels & Irssi::MSGLEVEL_ALL()) == Irssi::MSGLEVEL_ALL();
    push @options, ['-ALL','All filters','Clear filters...','%G'] if $levels;
    return @options;
}
sub matrix_ignore_rows {
    my ($s,$nick,$page) = @_;
    my $state = matrix_ignore_state($s,$nick);
    return (['menu','< Back'],['menu','Check /ignore','%K']) unless $state;
    my @options = matrix_ignore_choices($state);
    my $scope = 'On ' . $state->{network};
    if ($page eq 'ignore') {
        return (['menu','< Back','%G'], ['ignore',$scope,'%w'],
            map { ['filter_'.$_->[0], $_->[2], $_->[3]] } @options);
    }
    my ($choice) = grep { $page eq 'filter_'.$_->[0] } @options;
    return (['ignore','< Ignore'],['ignore','Filters changed','%K']) unless $choice;
    my $adding = $choice->[0] =~ /^\+/;
    return (['ignore','< Ignore','%G'],['ignore',$scope,'%w'],['ignore',$choice->[1]],
        ['apply_filter',$adding ? 'Confirm ignore' : 'Confirm removal',$adding ? '%R' : '%G']);
}
sub nicklist_menu_rows {
    my ($width, $height) = @_;
    my $hit = $matrix_nick_menu;
    my $ch = nicklist_current_channel();
    my $n = $ch && eval { $ch->nick_find($hit->{name}) };
    unless ($n && $n->{_irssi} eq $hit->{chat_key} && $n->{nick} eq $hit->{name}
            && netbar_focus_identity($ch) eq $hit->{connection}) {
        undef $matrix_nick_menu;
        return netbar_build_layout_rows();
    }
    my $page = $hit->{page} // 'menu';
    my $title = $n->{nick} . ($n->{gone} ? ' [AWAY]' : '');
    my @actions;
    if ($page eq 'ignore' || $page =~ /^filter_/) {
        @actions = matrix_ignore_rows($ch->{server},$n->{nick},$page);
    }
    elsif (my $mode = $matrix_member_modes{$page}) {
        @actions = (['menu','< Back','%G'], ['menu','On ' . (matrix_channel_hidden($ch) ? $matrix_hidden_label : $ch->{name}),'%w']);
        if (matrix_member_mode_allowed($ch,$n,$page)) {
            push @actions, ['mode_confirm','Confirm ' . $mode->[0], $mode->[3] ? '%R' : '%G'];
        } else {
            push @actions, ['menu','Mode changed','%K'];
        }
    }
    elsif ($page eq 'kick') {
        @actions = (['close','Cancel','%G'],['close','From ' . (matrix_channel_hidden($ch) ? $matrix_hidden_label : $ch->{name}),'%w']);
        push @actions, ['kick_confirm','Confirm kick','%R'] if matrix_can_kick($ch,$n->{nick});
    }
    elsif ($page eq 'colour') {
        @actions = matrix_nick_colour_rows($ch->{server},$n->{nick});
        push @actions, ['menu','< Back'];
    }
    else {
        @actions = (['query','Query'],['whois','WHOIS'],['ping','Ping'],['ver','Version'],
            ['colour','Nick colour >'],['copy','Copy nick'],['ignore','Ignore >']);
        if (matrix_can_kick($ch,$n->{nick})) {
            push @actions, ['kick','Kick...','%R'];
            for my $key ($n->{op} ? 'deop' : 'op', $n->{voice} ? 'devoice' : 'voice') {
                push @actions, [$key,$matrix_member_modes{$key}[0] . '...'];
            }
        }
        push @actions, ['close','Close'];
    }
    my @rows;
    for my $a (['close', $title . '  [x]','%G'], @actions) {
        my $button = { %$hit, type=>'NICK_MENU', direction=>$a->[0], action=>$page };
        push @rows, matrix_panel_line($width, ' ' . $a->[1], $a->[2] // '%W', $button);
    }
    return @rows;
}

# Copy precisely the validated nick chosen at click time, never a later row.
my @matrix_copy_pending;
sub matrix_copy_commit {
    my @batch = splice @matrix_copy_pending;
    return if $matrix_privacy || $matrix_unloading;
    for my $encoded (@batch) {
        my $seq = "\e]52;c;" . $encoded . "\a";
        netbar_matrix_write(netbar_matrix_in_screen() ? "\eP$seq\e\\" : $seq);
    }
}
sub matrix_copy_cancel {
    @matrix_copy_pending = ();
    matrix_cancel_paint('copy');
}

sub nicklist_action {
    return if $matrix_privacy;
    my ($hit, $op) = @_;
    my $menu = $matrix_nick_menu;
    # A stale menu button must never act on a different nick or a new page.
    if (($hit->{type} // '') eq 'NICK_MENU') {
        return unless $menu && $menu->{chat_key} eq $hit->{chat_key}
            && $menu->{name} eq $hit->{name} && $menu->{connection} eq $hit->{connection}
            && ($menu->{page} // '') eq ($hit->{action} // '');
    }
    matrix_name_end() if $op eq 'menu';
    undef $matrix_menu if $op eq 'menu';
    undef $matrix_nick_menu;
    netbar_schedule_refresh();
    return if $op eq 'close';
    my $ch = nicklist_current_channel() or return;
    return unless netbar_focus_identity($ch) eq $hit->{connection};
    my $s = $ch->{server};
    my $nick = $hit->{name};
    my $n = eval { $ch->nick_find($nick) };
    return unless $n && $n->{_irssi} eq $hit->{chat_key} && $n->{nick} eq $nick;
    my $pick = $op =~ /^filter_/;
    if ($pick) {
        return unless $menu && $menu->{page} eq 'ignore';
        my $state = matrix_ignore_state($s,$nick) or return;
        return unless grep { 'filter_'.$_->[0] eq $op } matrix_ignore_choices($state);
    }
    if ($pick || $op =~ /\A(?:menu|ignore|kick|colour)\z/ || exists $matrix_member_modes{$op}) {
        return if exists $matrix_member_modes{$op} && !matrix_member_mode_allowed($ch,$n,$op);
        return unless netbar_sidebar_window();
        return if $op eq 'kick' && !matrix_can_kick($ch,$nick);
        matrix_inbox_close();
        $matrix_nick_menu = {name=>$nick, chat_key=>$n->{_irssi}, connection=>$hit->{connection}, page=>$op};
        return netbar_refresh_all();
    }
    if ($op =~ /\Acolour_([a-z]+)\z/ && $menu && $menu->{page} eq 'colour') {
        return matrix_nick_colour_override($s,$nick,$1);
    }
    if ($op eq 'copy') {
        # OSC 52 is a write request only on explicit click. Never read or
        # overwrite the draft. The terminal may decline clipboard requests.
        my $bytes = matrix_terminal_plain_text($nick);
        utf8::encode($bytes) if utf8::is_utf8($bytes);
        return unless length($bytes) && length($bytes) <= 128;
        if (eval { require MIME::Base64; 1 }) {
            return netbar_navigation_notice('MATRIX: Clipboard queue busy.') if @matrix_copy_pending >= 16;
            push @matrix_copy_pending, MIME::Base64::encode_base64($bytes, '');
            matrix_copy_commit() unless matrix_defer_paint('copy',1);
        }
        return netbar_navigation_notice('MATRIX: Shift + select if clipboard is unavailable: ' . netbar_format_dynamic_text($nick));
    }
    return netbar_mouse_chat_open_query({name=>$nick, tag=>$s->{tag}, connection=>matrix_connection_identity($s)})
        if $op eq 'query';
    return unless $nick =~ /\A[A-Za-z_\[\]\\\x60^{}|~0-9][A-Za-z0-9_\[\]\\\x60^{}|~-]*\z/;
    if ($op eq 'mode_confirm') {
        return unless $menu && $hit->{type} eq 'NICK_MENU'
            && matrix_member_mode_allowed($ch,$n,$menu->{page});
        my $mode = $matrix_member_modes{$menu->{page}}[1];
        my $channel = $ch->{name} // '';
        return unless $channel =~ /\A[#&!+][^\s\x00-\x1f\x7f,;]+\z/;
        return $ch->command("mode $channel $mode $nick");
    }
    if ($op eq 'kick_confirm') {
        # Use the verified live channel, never a channel copied from screen text.
        return unless $menu && $menu->{page} eq 'kick' && $menu->{chat_key} eq $n->{_irssi}
            && $menu->{connection} eq netbar_focus_identity($ch) && $menu->{name} eq $nick
            && matrix_can_kick($ch,$nick);
        return $ch->command("kick $nick");
    }
    if ($op eq 'apply_filter' && $menu && $hit->{type} eq 'NICK_MENU') {
        my $state = matrix_ignore_state($s,$nick) or return;
        my ($choice) = grep { 'filter_'.$_->[0] eq $menu->{page} } matrix_ignore_choices($state);
        return unless $choice;
        $s->command("ignore -network $state->{network} $state->{mask} $choice->[0]");
        return nicklist_action({name=>$nick, chat_key=>$hit->{chat_key},
            connection=>$hit->{connection}}, 'ignore');
    }
    return matrix_whois_request($ch,$nick) if $op eq 'whois';
    $s->command("$op $nick") if $op =~ /\A(?:ping|ver)\z/;
}

sub nicklist_command_menu {
    my ($nick) = @_;
    return nicklist_action({},'close') unless length($nick // '');
    my $ch = nicklist_current_channel() or return;
    my $n = eval { $ch->nick_find($nick) };
    return netbar_navigation_notice('MATRIX: Choose a nick on this channel.') unless $n;
    nicklist_action({name=>$n->{nick}, chat_key=>$n->{_irssi}, connection=>netbar_focus_identity($ch)},'menu');
}


my ($nicklist_fit_timer,$nicklist_fit_goal);
my $nicklist_length = 0;
my $nicklist_width = 16;
my $nicklist_fifo_fh;

my $nicklist_redraw_timer;
my $nicklist_resize_timer;
my $nicklist_resize_done_timer;

sub nicklist_safe_int {
    my ($value, $default, $minimum, $maximum) = @_;
    $value = $default unless defined($value) && $value =~ /^-?\d+$/;
    $value = int($value);
    $value = $minimum if defined($minimum) && $value < $minimum;
    $value = $maximum if defined($maximum) && $value > $maximum;
    return $value;
}

sub nicklist_read_ansi_prefix {
    my ($setting, $fallback) = @_;
    my $value = Irssi::settings_get_str($setting);
    $value = $fallback unless defined $value;
    $value = matrix_decode_valid_utf8($value);
    $value =~ s/\\e/\033/g;

    # Prefix settings may contain SGR colour sequences, but never terminal
    # control strings such as OSC titles, cursor moves or line breaks.
    $value =~ s/\033(?!\[[0-9;]*m)//g;
    $value =~ s/[\x00-\x1a\x1c-\x1f\x7f-\x9f]//g;
    return length($value) ? $value : $fallback;
}

sub nicklist_prefix_plain_text {
    my ($prefix) = @_;
    $prefix = '' unless defined $prefix;
    $prefix =~ s/\033\[[0-9;]*m//g;
    return matrix_terminal_plain_text($prefix);
}

sub nicklist_read_settings {
    my $sort = lc(Irssi::settings_get_str('matrix_nick_sort') // '') eq 'activity' ? 'activity' : 'rank';
    if ($sort ne $nicklist_sort) {
        $nicklist_sort = $sort;
        nicklist_schedule_rebuild();
    }
    my $old_width = $nicklist_width;
    my $old_text_settings = join("\0", $nicklist_width, $nicklist_height,
        $nicklist_screen_prefix, @nicklist_mode_prefixes);

    $nicklist_screen_prefix =
        Irssi::settings_get_str('nicklist_screen_prefix') // '';
    $nicklist_screen_prefix = matrix_decode_valid_utf8($nicklist_screen_prefix);
    $nicklist_screen_prefix =~ s/\\e/\033/g;
    # SCREEN prefix follows the same terminal-safety rule as mode prefixes:
    # printable text and SGR colour sequences only. Empty remains valid.
    $nicklist_screen_prefix =~ s/\033(?!\[[0-9;]*m)//g;
    $nicklist_screen_prefix =~ s/[\x00-\x1a\x1c-\x1f\x7f-\x9f]//g;

    @nicklist_mode_prefixes = (
        nicklist_read_ansi_prefix(
            'nicklist_prefix_mode_op', "\033[1;37m@\033[m"
        ),
        nicklist_read_ansi_prefix(
            'nicklist_prefix_mode_halfop', "\033[90m%\033[m"
        ),
        nicklist_read_ansi_prefix(
            'nicklist_prefix_mode_voice', "\033[90m+\033[m"
        ),
        nicklist_read_ansi_prefix(
            'nicklist_prefix_mode_normal', "\033[90m \033[m"
        ),
    );

    $nicklist_width = nicklist_safe_int(
        Irssi::settings_get_int('nicklist_width'), 16, 4, 80,
    ) if $nicklist_mode != $NICKLIST_SCREEN;

    if ($nicklist_mode != $NICKLIST_SCREEN) {
        $nicklist_height = nicklist_safe_int(
            Irssi::settings_get_int('nicklist_height'), 24, 1, 1000,
        );
    }

    if ($nicklist_mode == $NICKLIST_SCREEN && ($old_width != $nicklist_width || (split(/\0/, $old_text_settings, -1))[2] ne $nicklist_screen_prefix)) {
        nicklist_schedule_screen_resize();
    }
    my $new_text_settings = join("\0", $nicklist_width, $nicklist_height,
        $nicklist_screen_prefix, @nicklist_mode_prefixes);
    nicklist_schedule_rebuild() if $old_text_settings ne $new_text_settings;
}

sub nicklist_channel_is_usable {
    my ($channel) = @_;
    return 0 unless $channel;
    return 0 unless uc($channel->{type} // '') eq 'CHANNEL';
    return 1 if uc($channel->{chat_type} // '') eq 'SILC';
    return $channel->{names_got} ? 1 : 0;
}

sub nicklist_current_channel {
    my $window = Irssi::active_win();
    return undef unless $window;
    my $channel = $window->{active};
    return nicklist_channel_is_usable($channel) ? $channel : undef;
}

sub nicklist_channel_matches {
    my ($server, $channel_name) = @_;
    return 0 unless $nicklist_active_channel && $server;
    return 0 unless defined($channel_name) && length($channel_name);

    my $active_server = $nicklist_active_channel->{server};
    return 0 unless $active_server;
    return 0 unless lc($active_server->{tag} // '') eq lc($server->{tag} // '');
    return matrix_irc_casefold($server, $nicklist_active_channel->{name}) eq matrix_irc_casefold($server, $channel_name) ? 1 : 0;
}

sub nicklist_mode_for_nick {
    my ($nick) = @_;
    return $NICKLIST_MODE_NORMAL unless $nick;
    return $NICKLIST_MODE_OP     if $nick->{op};
    return $NICKLIST_MODE_HALFOP if $nick->{halfop};
    return $NICKLIST_MODE_VOICE  if $nick->{voice};
    return $NICKLIST_MODE_NORMAL;
}

sub matrix_list_mode {
    my $mode = lc(Irssi::settings_get_str('matrix_list_colours') // '');
    return $mode =~ /\A(?:default|mixed|ranks)\z/ ? $mode : 'follow';
}
my %matrix_list_ansi = (red=>91,green=>92,yellow=>93,cyan=>96,blue=>94,
    pink=>95,white=>97,grey=>37,dim=>90);
my %matrix_list_irc = ('%r'=>31,'%g'=>32,'%y'=>33,'%b'=>34,'%m'=>35,'%c'=>36,'%w'=>37,
    '%K'=>90,'%R'=>91,'%G'=>92,'%Y'=>93,'%B'=>94,'%M'=>95,'%C'=>96,'%W'=>97);
sub matrix_list_colour {
    my ($entry,$mode,$policy) = @_;
    $policy //= matrix_list_mode();
    return if $policy eq 'default' || ($policy eq 'follow' && matrix_public_palette() eq 'off');
    if ($policy eq 'ranks') {
        my $field = (qw(op halfop voice normal))[$mode];
        my $name = lc(Irssi::settings_get_str('matrix_list_'.$field) // '');
        return $matrix_list_ansi{$name} // 37;
    }
    my $ch = $nicklist_active_channel or return;
    return unless $ch->{server};
    my $tone = matrix_public_nick_tone($ch->{server},$entry->{nick},$ch->{name},$policy) // '';
    return $matrix_list_irc{$tone} if exists $matrix_list_irc{$tone};
    return matrix_ansi_cube($tone);
}

sub nicklist_calc_entry_text {
    my ($entry) = @_;
    return unless $entry;

    my $raw_nick = matrix_terminal_plain_text($entry->{nick} // '');
    my $mode = int($entry->{mode} // $NICKLIST_MODE_NORMAL);
    $mode = $NICKLIST_MODE_NORMAL
        if $mode < $NICKLIST_MODE_OP || $mode > $NICKLIST_MODE_NORMAL;
    my $prefix = $nicklist_mode_prefixes[$mode];
    my $plain = nicklist_prefix_plain_text($prefix);
    if (matrix_text_width($plain) >= $nicklist_width) {
        $prefix = matrix_text_truncate_cells($plain, $nicklist_width - 1);
    }
    my $prefix_cells = matrix_text_width(nicklist_prefix_plain_text($prefix));
    my $nick_cells = $nicklist_width - $prefix_cells;
    $nick_cells = 1 if $nick_cells < 1;
    my $shown = $raw_nick;
    $shown = matrix_text_truncate_cells($shown, $nick_cells) if matrix_text_width($shown) > $nick_cells;
    my $padding = ' ' x ($nick_cells - matrix_text_width($shown));

    # ANSI equivalents of Irssi colours:
    # %K = bright black / dark grey, %W = bold white, %w = white.
    my $RESET = "\033[m";
    my $K     = "\033[90m";
    my $W     = "\033[1;37m";
    my $w     = "\033[37m";

    my $nick_colour;
    if ($mode == $NICKLIST_MODE_OP) {
        $nick_colour = $W;
    }
    elsif ($mode == $NICKLIST_MODE_VOICE) {
        $nick_colour = $w;
    }
    elsif ($mode == $NICKLIST_MODE_HALFOP) {
        $nick_colour = $K;
    }
    else {
        $nick_colour = $K;
    }

    $nick_colour = "\e[" . matrix_accent_ansi() . "m" if $entry->{speaker};
    $nick_colour = "\e[1;36m" if $entry->{id} eq $nicklist_found;
    my $ansi = exists($entry->{initial_ansi}) ? delete($entry->{initial_ansi})
        : matrix_list_colour($entry,$mode);
    if (defined $ansi) {
        $nick_colour = "\e[" . $ansi . 'm';
        $prefix = $nick_colour.nicklist_prefix_plain_text($prefix).$RESET if matrix_list_mode() eq 'ranks';
        $nick_colour .= "\e[7m" if $entry->{id} eq $nicklist_found;
    }
    $entry->{text} = $prefix . $nick_colour . $shown . $RESET . $padding;
}

sub nicklist_width_for_screen {
    my ($columns,$gap) = @_;
    my $min = nicklist_safe_int(Irssi::settings_get_int('nicklist_width'),16,4,80);
    my $size = $min;
    if (Irssi::settings_get_bool('matrix_list_auto_width')) {
        my $max = nicklist_safe_int(Irssi::settings_get_int('matrix_list_max_width'),24,$min,80);
        $size = $nicklist_length if $nicklist_length > $min;
        $size = $max if $size > $max;
    }
    # Keep room for Irssi even after an external terminal resize.
    if ($columns) {
        my $available = $columns - $gap - 20;
        $size = $available if $size > $available;
    }
    return $size < 4 ? 4 : $size;
}

sub nicklist_fit_cancel {
    Irssi::timeout_remove($nicklist_fit_timer) if defined $nicklist_fit_timer;
    undef $nicklist_fit_timer;
    undef $nicklist_fit_goal;
}
sub nicklist_fit_later {
    return nicklist_fit_cancel() if $matrix_unloading || $matrix_privacy
        || $nicklist_mode != $NICKLIST_SCREEN || !$nicklist_full_width;
    my $gap = $nicklist_full_width - $nicklist_width - $nicklist_irssi_width;
    my $goal = nicklist_width_for_screen($nicklist_full_width,$gap);
    return nicklist_fit_cancel() if $goal == $nicklist_width;
    return if defined $nicklist_fit_timer && $goal == $nicklist_fit_goal;
    nicklist_fit_cancel();
    $nicklist_fit_goal = $goal;
    $nicklist_fit_timer = Irssi::timeout_add_once(
        $goal > $nicklist_width ? 180 : 2200,'nicklist_fit_tick',0);
}
sub nicklist_fit_tick {
    undef $nicklist_fit_timer;
    return if $matrix_unloading || $matrix_privacy || $nicklist_mode != $NICKLIST_SCREEN
        || !$nicklist_full_width || defined $nicklist_resize_timer;
    return nicklist_fit_later() if $nicklist_screen_resizing || matrix_list_transition();
    my ($cols,$rows) = nicklist_terminal_size();
    return nicklist_schedule_screen_resize()
        if $cols != $nicklist_irssi_width || $rows != $nicklist_height+1;
    my $gap = $nicklist_full_width - $nicklist_width - $cols;
    my $width = nicklist_width_for_screen($nicklist_full_width,$gap);
    return if $width == $nicklist_width;
    my $next = $nicklist_full_width - $width - $gap;
    return if $next < 20;
    $nicklist_screen_resizing = 1;
    if (!nicklist_set_pty_width($cols,$rows,$next)) {
        $nicklist_screen_resizing = 0;
        return nicklist_schedule_screen_resize();
    }
    $nicklist_width = $width;
    $nicklist_irssi_width = $next;
    @nicklist_hits = ();
    undef $nicklist_buttons;
    $nicklist_prev_lines = $nicklist_height;
    $nicklist_resize_done_timer = Irssi::timeout_add_once(300,'nicklist_screen_resize_done',0);
    nicklist_make();
}

sub nicklist_make {
    return if $matrix_unloading || $nicklist_mode == $NICKLIST_OFF;
    @nicklist_entries = ();
    %nicklist_by_id = ();
    $nicklist_speaker_id = '';

    my $channel = nicklist_current_channel();
    my $key = $channel ? netbar_channel_key($channel->{server}, $channel->{name}) : '';
    if ($key ne $nicklist_channel_key) {
        $nicklist_scroll_pos = 0;
        nicklist_reset_find();
    }
    $nicklist_channel_key = $key;
    if (!$channel) {
        $nicklist_active_channel = undef;
        nicklist_fit_cancel();
        nicklist_need_redraw();
        return;
    }

    $nicklist_active_channel = $channel;
    my @nicks = eval { $channel->nicks() };
    @nicks = () if $@;

    my $activity = $nicklist_activity{$key} || [];
    my %rank;
    $rank{$activity->[$_]} = $_ for 0 .. $#$activity;
    for my $nick (@nicks) {
        next unless $nick && defined($nick->{nick});
        my $id = $nick->{_irssi} // '';
        push @nicklist_entries, {
            nick => $nick->{nick}, id => $id,
            mode => nicklist_mode_for_nick($nick),
            speaker => ($rank{$id} // 99) == 0,
            recent => $nicklist_sort eq 'activity' ? ($rank{$id} // 99) : 0,
            name_key => lc($nick->{nick}),
        };
    }
    if ($nicklist_mode == $NICKLIST_SCREEN) {
        $nicklist_length = 0;
        if (Irssi::settings_get_bool('matrix_list_auto_width')) {
            my @cells = map { matrix_text_width(nicklist_prefix_plain_text($_)) } @nicklist_mode_prefixes;
            for my $row (@nicklist_entries) {
                my $size = $cells[$row->{mode}] + matrix_text_width(matrix_terminal_plain_text($row->{nick}));
                $nicklist_length = $size if $size > $nicklist_length;
            }
        }
        nicklist_fit_later();
    }
    @nicklist_entries = sort {
        $a->{recent} <=> $b->{recent} || $a->{mode} <=> $b->{mode}
            || $a->{name_key} cmp $b->{name_key}
    } @nicklist_entries;
    # Preserve the order in which Mixed assigns colours, including names
    # below the fold. Formatting and padding can wait until a row is visible.
    my $policy = matrix_list_mode();
    my $mixed = $policy eq 'mixed' || ($policy eq 'follow' && matrix_public_palette() eq 'mixed');
    for my $pos (0 .. $#nicklist_entries) {
        my $e = $nicklist_entries[$pos];
        $e->{index} = $pos;
        $nicklist_by_id{$e->{id}} = $e;
        $nicklist_speaker_id = $e->{id} if $e->{speaker};
        $e->{initial_ansi} = matrix_list_colour($e,$e->{mode},$policy) if $mixed;
    }
    nicklist_reset_find() if length($nicklist_found) && !$nicklist_by_id{$nicklist_found};
    # Bound history to current membership and remove departed nicks.
    @$activity = grep { $nicklist_by_id{$_} } @$activity;

    nicklist_need_redraw();
}

sub nicklist_run_rebuild {
    # Under load both callbacks may be ready at once. Let the masked
    # transition start before formatting the new channel's entire list.
    # Keep the rebuild marked pending so it owns the first list repaint.
    matrix_list_start_frame() if $nicklist_mode == $NICKLIST_SCREEN;
    undef $nicklist_rebuild_timer;
    nicklist_read_settings();
    nicklist_make();
}

sub nicklist_schedule_rebuild {
    return if $matrix_unloading || $nicklist_mode == $NICKLIST_OFF;
    return if defined $nicklist_rebuild_timer; # Keep the first deadline.
    $nicklist_rebuild_timer = Irssi::timeout_add_once(
        25, 'nicklist_run_rebuild', 0,
    );
}

# Assemble cursor save, all rows and cursor restore in one byte string.
# Never interleave individual lines with the buffered native renderer.
my $nicklist_frame = '';
sub nicklist_write_start {
    return unless $nicklist_mode == $NICKLIST_SCREEN;
    $nicklist_frame = $nicklist_full_width ? "\e7" : "\033P\033[s\033\\";
}

sub nicklist_write_end {
    return unless $nicklist_mode == $NICKLIST_SCREEN;
    $nicklist_frame .= $nicklist_full_width ? "\e8" : "\033P\033[u\033\\";
    netbar_matrix_write($nicklist_frame);
    $nicklist_frame = '';
}

sub nicklist_fifo_write {
    my ($data) = @_;
    return 0 unless $nicklist_fifo_fh;
    local $SIG{PIPE} = 'IGNORE';

    utf8::encode($data) if utf8::is_utf8($data);
    my $written = syswrite($nicklist_fifo_fh, $data);
    return defined($written) && $written == length($data) ? 1 : 0;
}

sub nicklist_write_line {
    my ($line, $data) = @_;
    $data = ' ' x $nicklist_width if $matrix_privacy;
    $line = int($line // 0);
    $data = '' unless defined $data;

    if ($nicklist_mode == $NICKLIST_SCREEN) {
        my $row = "\033[" . ($line + 1) . ';'
            . ($nicklist_irssi_width + 1) . 'H'
            . $nicklist_screen_prefix . $data;
        $row = "\033P" . $row . "\033\\" unless $nicklist_full_width;
        utf8::encode($row) if utf8::is_utf8($row);
        $nicklist_frame .= $row;
        return 1;
    }

    return unless $nicklist_mode == $NICKLIST_FIFO;

    if ($line < $nicklist_prev_lines && $nicklist_fifo_prev_width > $nicklist_width) {
        $data .= ' ' x ($nicklist_fifo_prev_width - $nicklist_width);
    }
    $data = "\033[m$data";
    if ($line == $nicklist_cursor_line + 1) {
        $data = "\n$data";
    }
    elsif ($line == $nicklist_cursor_line) {
        $data = "\033[1G$data";
    }
    else {
        $data = "\033[" . ($line + 1) . ";0H$data";
    }
    unless (nicklist_fifo_write($data)) {
        nicklist_fifo_stop(0);
        Irssi::print('nicklist: FIFO write failed. Output stopped.', Irssi::MSGLEVEL_CLIENTERROR());
        return 0;
    }
    $nicklist_cursor_line = $line;
    return 1;
}

sub nicklist_has_pager {
    return $nicklist_mode == $NICKLIST_SCREEN && $nicklist_full_width
        && $nicklist_height >= 3 && @nicklist_entries > $nicklist_height;
}

sub nicklist_max_scroll {
    my $visible = $nicklist_height - (nicklist_has_pager() ? 2 : 0);
    return @nicklist_entries > $visible ? scalar(@nicklist_entries) - $visible : 0;
}

sub nicklist_pager_hit {
    my ($x, $y, $cols, $rows) = @_;
    return unless $nicklist_mode == $NICKLIST_SCREEN && $nicklist_full_width
        && !$nicklist_screen_resizing && !defined($nicklist_resize_timer)
        && !defined($nicklist_rebuild_timer) && !$nicklist_need_redraw
        && $cols == $nicklist_irssi_width && $rows == $nicklist_height + 1
        && $x >= $nicklist_irssi_width && $x < $nicklist_full_width
        && $y >= 0 && $y < $nicklist_height;
    my $chan = nicklist_current_channel() or return;
    my $identity = netbar_focus_identity($chan);
    return unless length($identity) && $nicklist_buttons && $identity eq $nicklist_buttons;
    my $step = $y == 0 ? -$nicklist_step
        : $y == $nicklist_height - 1 ? $nicklist_step : 0;
    return {type=>'NICK_PAGE', direction=>$step, connection=>$identity}
        if nicklist_has_pager() && $step;
    my $entry = $nicklist_hits[$y] or return;
    return {type=>'NICK_USER', name=>$entry->[0], chat_key=>$entry->[1], connection=>$identity};
}

sub nicklist_wheel {
    my ($x, $y, $cols, $rows, $direction) = @_;
    nicklist_scroll($direction * $nicklist_step)
        if nicklist_has_pager() && nicklist_pager_hit($x,$y,$cols,$rows);
}

sub nicklist_button_text {
    my ($down, $index, $active) = @_;
    my $label = ($down ? "\x{25bc}" : "\x{25b2}");
    $label .= ' ' if $nicklist_width > 4;
    $label .= ($down ? '+' : '-') . $nicklist_step;
    my $space = $nicklist_width - length($label);
    my $number = length($index) < $space ? "$index" : '';
    return ($active ? "\e[1;37m" : "\e[90m") . $label . "\e[m"
        . (' ' x ($space - length($number))) . "\e[90m" . $number . "\e[m";
}

my $nicklist_repair_due;
sub nicklist_redraw {
    undef $nicklist_repair_due;
    undef $nicklist_redraw_timer;
    # Privacy has already disabled hit testing and masked native views.
    # Blank the margin at the first safe tty boundary, including under Screen.
    if ($nicklist_mode == $NICKLIST_SCREEN && matrix_defer_paint('nicks')) {
        $nicklist_need_redraw = 1;
        return;
    }
    nicklist_render_rows();
}

sub nicklist_render_rows {
    @nicklist_hits = ();
    $nicklist_need_redraw = 0;
    undef $nicklist_buttons;
    return if $nicklist_mode == $NICKLIST_OFF;

    my $pager = nicklist_has_pager();
    my $max_scroll = nicklist_max_scroll();
    $nicklist_scroll_pos = $max_scroll if $nicklist_scroll_pos > $max_scroll;
    $nicklist_scroll_pos = 0 if $nicklist_scroll_pos < 0;
    my $capacity = $nicklist_height - ($pager ? 2 : 0);
    my $line = 0;
    nicklist_write_start();
    if ($pager) {
        nicklist_write_line($line++, nicklist_button_text(
            0, $nicklist_scroll_pos + 1, $nicklist_scroll_pos > 0));
    }
    my $end = $nicklist_scroll_pos + $capacity;
    $end = scalar @nicklist_entries if $end > @nicklist_entries;
    for (my $i = $nicklist_scroll_pos; $i < $end; $i++) {
        my $entry = $nicklist_entries[$i];
        nicklist_calc_entry_text($entry) unless defined $entry->{text};
        $nicklist_hits[$line] = [@{$entry}{qw(nick id)}];
        return unless nicklist_write_line($line++, $entry->{text});
    }
    if ($pager) {
        nicklist_write_line($line++, nicklist_button_text(
            1, $end, $nicklist_scroll_pos < $max_scroll));
    }
    if ($nicklist_mode == $NICKLIST_SCREEN) {
        my $chan = nicklist_current_channel();
        $nicklist_buttons = netbar_focus_identity($chan)
            if $chan && netbar_channel_key($chan->{server}, $chan->{name}) eq $nicklist_channel_key;
    }
    my $real_lines = $line;
    my $clear_to = $nicklist_prev_lines;
    $clear_to = $nicklist_height
        if $nicklist_mode == $NICKLIST_SCREEN && $clear_to > $nicklist_height;
    while ($line < $clear_to) {
        return unless nicklist_write_line($line++, ' ' x $nicklist_width);
    }
    $nicklist_fifo_prev_width = $nicklist_width if $nicklist_mode == $NICKLIST_FIFO;
    $nicklist_prev_lines = $real_lines;
    nicklist_write_end();
}

sub nicklist_doctor_summary {
    return 'off' unless $nicklist_mode;
    my $type = $nicklist_mode == $NICKLIST_SCREEN ? 'SCREEN' : 'FIFO';
    my $layout = $nicklist_screen_resizing ? 'resizing'
        : $nicklist_mode == $NICKLIST_SCREEN && !$nicklist_full_width ? 'fallback width' : 'ready';
    return "$type, ${nicklist_width}x${nicklist_height}, $nicklist_sort, $layout";
}

sub nicklist_privacy_redraw {
    nicklist_fit_later();
    return if $nicklist_mode == $NICKLIST_OFF;
    Irssi::timeout_remove($nicklist_redraw_timer) if defined $nicklist_redraw_timer;
    matrix_cancel_paint('nicks');
    @nicklist_hits = ();
    undef $nicklist_buttons;
    $nicklist_prev_lines = $nicklist_height if $nicklist_mode == $NICKLIST_SCREEN;
    nicklist_redraw();
}

sub nicklist_need_redraw {
    return if $nicklist_mode == $NICKLIST_OFF;
    $nicklist_need_redraw = 1;
    return if defined $nicklist_redraw_timer || $matrix_paint_waiting{nicks};
    return if $nicklist_mode == $NICKLIST_SCREEN && matrix_list_transition()
        && matrix_defer_paint('nicks',1);
    $nicklist_redraw_timer = Irssi::timeout_add_once(
        ($nicklist_mode == $NICKLIST_SCREEN ? 25 : 10), 'nicklist_redraw', 0,
    );
}

sub nicklist_terminal_size {
    my ($columns, $rows);

    eval {
        require Term::ReadKey;
        ($columns, $rows) = Term::ReadKey::GetTerminalSize(*STDOUT);
    };

    if (!$columns || !$rows) {
        my $winsize = '';
        if (open my $tty, '+<', '/dev/tty') {
            if (ioctl($tty, 0x5413, $winsize)) {
                my ($r, $c) = unpack('S4', $winsize);
                ($columns, $rows) = ($c, $r) if $c && $r;
            }
            close $tty;
        }
    }

    $columns ||= nicklist_safe_int($ENV{COLUMNS}, 80, 20, 10000);
    $rows    ||= nicklist_safe_int($ENV{LINES}, 24, 2, 10000);
    return (int($columns), int($rows));
}


sub nicklist_screen_binary {
    for my $candidate ('/usr/bin/screen', '/bin/screen') {
        return $candidate if -x $candidate && -f $candidate;
    }
    return '';
}

sub nicklist_screen_command {
    my (@args) = @_;
    my $sty = $ENV{STY};
    return 0 unless defined($sty) && length($sty);
    return 0 unless $sty =~ /\A[A-Za-z0-9_.:\/-]+\z/;
    return 0 if $sty =~ /\A-/;

    my $screen = nicklist_screen_binary();
    return 0 unless length $screen;
    return system($screen, '-x', $sty, '-X', @args) == 0 ? 1 : 0;
}

# GNU Screen clips mouse reports to the size of its virtual window. Keep
# that layer fitted and reserve space only in the Irssi slave PTY. Check
# ownership before restoring: a real terminal resize supersedes our size.
sub nicklist_set_pty_width {
    my ($expected, $rows, $width) = @_;
    return 0 unless $^O eq 'linux' && -t STDIN && $width > 0;
    my $ws = '';
    return 0 unless ioctl(STDIN, 0x5413, $ws);
    my ($r, $c, $px, $py) = unpack('S4', $ws);
    return 0 unless $r == $rows && $c == $expected;
    $ws = pack('S4', $r, $width, $px, $py);
    return ioctl(STDIN, 0x5414, $ws) ? 1 : 0;
}

sub nicklist_restore_width {
    return 1 unless $nicklist_full_width;
    my ($cols, $rows) = nicklist_terminal_size();
    if ($cols == $nicklist_irssi_width && $rows == $nicklist_height + 1) {
        return 0 unless nicklist_set_pty_width($cols, $rows, $nicklist_full_width);
    }
    $nicklist_full_width = 0;
    return 1;
}

sub nicklist_screen_resize_done {
    undef $nicklist_resize_done_timer;
    $nicklist_screen_resizing = 0;
    if ($nicklist_full_width) {
        my ($cols, $rows) = nicklist_terminal_size();
        if ($cols != $nicklist_irssi_width || $rows != $nicklist_height + 1) {
            nicklist_schedule_screen_resize();
            return;
        }
    }
    nicklist_need_redraw();
    nicklist_schedule_rebuild();
    netbar_force_rebuild() if defined &netbar_force_rebuild;
}

sub nicklist_screen_size {
    # The reserved separator occupies one extra cell. Reserve longer custom prefixes too.
    my $gap = matrix_text_width(nicklist_prefix_plain_text($nicklist_screen_prefix));
    $gap = 1 if $gap < 1;
    Irssi::timeout_remove($nicklist_resize_timer)
        if defined $nicklist_resize_timer;
    undef $nicklist_resize_timer;
    return 0 unless $nicklist_mode == $NICKLIST_SCREEN;

    if (defined $nicklist_resize_done_timer) {
        Irssi::timeout_remove($nicklist_resize_done_timer);
        undef $nicklist_resize_done_timer;
    }
    $nicklist_screen_resizing = 1;
    undef $nicklist_buttons;
    unless (nicklist_restore_width() && nicklist_screen_command('fit')) {
        $nicklist_screen_resizing = 0;
        return 0;
    }

    my ($columns, $rows) = nicklist_terminal_size();
    nicklist_fit_cancel();
    $nicklist_width = nicklist_width_for_screen($columns,$gap);
    $nicklist_irssi_width = $columns - $nicklist_width - $gap;
    if ($nicklist_irssi_width < 20 || $rows < 2) {
        $nicklist_screen_resizing = 0;
        Irssi::print('nicklist: terminal too small. Minimum width: '
            . ($nicklist_width + 20 + $gap) . ' columns, minimum height: 2 rows.',
            Irssi::MSGLEVEL_CLIENTERROR());
        return 0;
    }
    $nicklist_height = $rows - 1;
    $nicklist_height = 1 if $nicklist_height < 1;

    if (nicklist_set_pty_width($columns, $rows, $nicklist_irssi_width)) {
        $nicklist_full_width = $columns;
    }
    elsif (!nicklist_screen_command('width', '-w', $nicklist_irssi_width)) {
        # Best effort: return the Screen display to its fitted width if the
        # requested nicklist split could not be applied.
        nicklist_screen_command('fit');
        $nicklist_screen_resizing = 0;
        return 0;
    }

    Irssi::timeout_remove($nicklist_resize_done_timer)
        if defined $nicklist_resize_done_timer;
    $nicklist_resize_done_timer = Irssi::timeout_add_once(
        1000, 'nicklist_screen_resize_done', 0,
    );
    return 1;
}

sub nicklist_screen_resize_tick {
    return unless $nicklist_mode == $NICKLIST_SCREEN;
    return if nicklist_screen_size();

    # A later Screen failure must not leave the UI claiming SCREEN mode is
    # active with stale geometry. Drop cleanly to OFF; a subsequent
    # /nicklist screen can retry from a fresh state.
    nicklist_screen_stop(0);
    Irssi::print(
        'nicklist: GNU Screen resize failed; SCREEN mode was disabled.',
        Irssi::MSGLEVEL_CLIENTERROR(),
    );
}

sub nicklist_schedule_screen_resize {
    return unless $nicklist_mode == $NICKLIST_SCREEN;
    Irssi::timeout_remove($nicklist_resize_timer)
        if defined $nicklist_resize_timer;
    $nicklist_resize_timer = Irssi::timeout_add_once(
        100, 'nicklist_run_scheduled_screen_resize', 0,
    );
}

sub nicklist_run_scheduled_screen_resize {
    undef $nicklist_resize_timer;
    return if $matrix_unloading;
    nicklist_screen_resize_tick();
}

sub nicklist_signal_terminal_resized {
    return if $nicklist_screen_resizing;
    nicklist_schedule_screen_resize();
}

# Erase-to-end-of-line in Irssi can reach the Screen margin. Promote
# a pending cosmetic redraw to the next safe frame, once per batch.
sub nicklist_screen_repair {
    return if $matrix_unloading || $nicklist_mode != $NICKLIST_SCREEN;
    return if $matrix_paint_waiting{nicks};
    return nicklist_need_redraw() if !$nicklist_full_width || $nicklist_screen_resizing
        || defined($nicklist_resize_timer);
    # Changing the left split temporarily changes focus. The restore
    # schedules a rebuild even if the same channel is active again.
    # Do not accelerate stale entries from a different conversation.
    if (defined $nicklist_rebuild_timer) {
        my $ch = nicklist_current_channel();
        return unless $ch && $nicklist_active_channel && $ch->{_irssi}
            && $ch->{_irssi} eq ($nicklist_active_channel->{_irssi} // '');
    }
    Irssi::timeout_remove($nicklist_redraw_timer) if defined $nicklist_redraw_timer;
    undef $nicklist_redraw_timer;
    $nicklist_need_redraw = 1;
    $nicklist_repair_due = Time::HiRes::clock_gettime(Time::HiRes::CLOCK_MONOTONIC()) + 0.040;
    matrix_defer_paint('nicks',1);
}

# One socket dispatch may process a long batch without yielding to the
# writable watch. Between events, restore only the live, unchanged view.
# The queued final paint remains responsible for the tail of the batch.
sub nicklist_stream_repair {
    return unless defined $nicklist_repair_due && $matrix_paint_waiting{nicks};
    return if $matrix_privacy || $matrix_unloading || $matrix_refresh_freeze_depth
        || matrix_list_transition() || $nicklist_screen_resizing || !$nicklist_full_width
        || defined($nicklist_resize_timer) || defined($nicklist_rebuild_timer);
    my $now = Time::HiRes::clock_gettime(Time::HiRes::CLOCK_MONOTONIC());
    return if $now < $nicklist_repair_due;
    $nicklist_repair_due = $now + 0.040;
    my $ch = nicklist_current_channel() or return;
    return unless $nicklist_active_channel && $ch->{_irssi}
        && $ch->{_irssi} eq ($nicklist_active_channel->{_irssi} // '');
    my ($cols,$rows) = nicklist_terminal_size();
    return unless $cols == $nicklist_irssi_width && $rows == $nicklist_height + 1;
    nicklist_render_rows();
}

sub nicklist_screen_after_redraw {
    return if $nicklist_screen_resizing || defined $nicklist_resize_timer;
    nicklist_screen_repair();
}

sub nicklist_signal_page_scrolled {
    $nicklist_prev_lines = $nicklist_height;
    nicklist_screen_repair();
}

sub nicklist_signal_gui_print_finished {
    return if $matrix_paint_waiting{nicks};

    my ($window) = @_;
    # Hidden chat lines cannot erase the Screen margin. A real speaker
    # change, membership update, resize or native redraw has its own path.
    return if matrix_list_masked($window);
    my $active = Irssi::active_win();
    if ($window && $active && defined($window->{refnum})
        && defined($active->{refnum})
        && int($window->{refnum}) == int($active->{refnum})) {
        nicklist_screen_repair();
        return;
    }

    my $wanted = Irssi::settings_get_str('nicklist_screen_split_windows') // '';
    return if $wanted eq '';
    if ($wanted eq '*') {
        nicklist_screen_repair();
        return;
    }

    for my $candidate (grep { length } split /[ ,]+/, $wanted) {
        next unless $window;
        if ((defined($window->{refnum}) && "$window->{refnum}" eq $candidate)
            || (defined($window->{name}) && $window->{name} eq $candidate)) {
            nicklist_screen_repair();
            return;
        }
    }
}

sub nicklist_screen_start {
    if (!defined($ENV{STY}) || $ENV{STY} eq '') {
        Irssi::print(
            'nicklist: SCREEN mode requires GNU Screen.',
            Irssi::MSGLEVEL_CLIENTERROR(),
        );
        return;
    }
    return if $nicklist_mode == $NICKLIST_SCREEN;

    nicklist_fifo_stop(0) if $nicklist_mode == $NICKLIST_FIFO;
    nicklist_read_settings();
    $nicklist_mode = $NICKLIST_SCREEN;
    $nicklist_prev_lines = 0;

    unless (nicklist_screen_size()) {
        $nicklist_mode = $NICKLIST_OFF;
        $nicklist_screen_resizing = 0;
        nicklist_discard_cached_list();
        Irssi::print(
            'nicklist: failed to configure GNU Screen; SCREEN mode was not enabled.',
            Irssi::MSGLEVEL_CLIENTERROR(),
        );
        return;
    }

    # Reserve the repair before other print handlers enqueue work.
    # This signal never writes directly into the native print stream.
    Irssi::signal_add_first(
        'gui print text finished', 'nicklist_signal_gui_print_finished',
    );
    Irssi::signal_add_last('gui page scrolled', 'nicklist_signal_page_scrolled');
    Irssi::signal_add_first('command redraw', 'nicklist_screen_after_redraw');
    Irssi::signal_add_first('key refresh_screen', 'nicklist_screen_after_redraw');
    Irssi::signal_add_first('gui window resized', 'nicklist_screen_after_redraw');
    Irssi::signal_add_first('mainwindow resized', 'nicklist_screen_after_redraw');
    Irssi::signal_add_first('server event', 'nicklist_stream_repair');
    Irssi::signal_add('terminal resized', 'nicklist_signal_terminal_resized');

    nicklist_make();
    Irssi::print('nicklist: SCREEN mode enabled.');
}

sub nicklist_screen_stop {
    my ($announce) = @_;
    return unless $nicklist_mode == $NICKLIST_SCREEN;
    undef $nicklist_repair_due;
    matrix_cancel_paint('nicks');
    Irssi::timeout_remove($nicklist_redraw_timer) if defined $nicklist_redraw_timer;
    undef $nicklist_redraw_timer;
    $nicklist_need_redraw = 0;

    if (defined $nicklist_resize_timer) {
        Irssi::timeout_remove($nicklist_resize_timer);
        undef $nicklist_resize_timer;
    }
    if (defined $nicklist_resize_done_timer) {
        Irssi::timeout_remove($nicklist_resize_done_timer);
        undef $nicklist_resize_done_timer;
    }
    $nicklist_screen_resizing = 0;
    $nicklist_mode = $NICKLIST_OFF;
    Irssi::signal_remove(
        'gui print text finished', 'nicklist_signal_gui_print_finished',
    );
    Irssi::signal_remove('gui page scrolled', 'nicklist_signal_page_scrolled');
    Irssi::signal_remove('command redraw', 'nicklist_screen_after_redraw');
    Irssi::signal_remove('key refresh_screen', 'nicklist_screen_after_redraw');
    Irssi::signal_remove('gui window resized', 'nicklist_screen_after_redraw');
    Irssi::signal_remove('mainwindow resized', 'nicklist_screen_after_redraw');
    Irssi::signal_remove('server event', 'nicklist_stream_repair');
    Irssi::signal_remove('terminal resized', 'nicklist_signal_terminal_resized');

    nicklist_restore_width();
    nicklist_screen_command('fit');
    $nicklist_prev_lines = 0;
    netbar_force_rebuild() if defined &netbar_force_rebuild;
    nicklist_discard_cached_list();
    Irssi::print('nicklist: SCREEN mode disabled.') if $announce;
}

sub nicklist_fifo_start {
    my $path = Irssi::settings_get_str('nicklist_fifo_path') // '';
    if ($path eq '') {
        Irssi::print('nicklist: nicklist_fifo_path is empty.', Irssi::MSGLEVEL_CLIENTERROR());
        return;
    }

    my @lst = lstat($path);
    if (!@lst) {
        require POSIX;
        if (!POSIX::mkfifo($path, 0600)) {
            Irssi::print(
                "nicklist: cannot create FIFO $path: $!",
                Irssi::MSGLEVEL_CLIENTERROR(),
            );
            return;
        }
        # mkfifo already requested 0600. Never chmod a pathname which could
        # have been replaced by a symlink since creation.
        Irssi::print(
            "nicklist: private FIFO created. Run in another terminal: cat $path",
        );
        return;
    }

    if (-l _ || !-p _) {
        Irssi::print(
            "nicklist: $path is not a direct FIFO (symlinks are rejected).",
            Irssi::MSGLEVEL_CLIENTERROR(),
        );
        return;
    }
    if ($lst[4] != $<) {
        Irssi::print(
            "nicklist: FIFO $path is not owned by the current user.",
            Irssi::MSGLEVEL_CLIENTERROR(),
        );
        return;
    }

    if (!$MATRIX_O_NOFOLLOW) {
        Irssi::print(
            'nicklist: O_NOFOLLOW is unavailable; FIFO mode was refused for safety.',
            Irssi::MSGLEVEL_CLIENTERROR(),
        );
        return;
    }

    my $fh;
    my $flags = O_WRONLY | O_NONBLOCK | $MATRIX_O_NOFOLLOW;
    if (!sysopen($fh, $path, $flags)) {
        Irssi::print(
            "nicklist: cannot safely open FIFO $path: $!. Run: cat $path",
            Irssi::MSGLEVEL_CLIENTERROR(),
        );
        return;
    }

    my @opened = stat($fh);
    if (!@opened || !-p $fh || $opened[4] != $<
        || $opened[0] != $lst[0] || $opened[1] != $lst[1]) {
        close $fh;
        Irssi::print(
            "nicklist: opened FIFO validation failed for $path.",
            Irssi::MSGLEVEL_CLIENTERROR(),
        );
        return;
    }
    # Perl applies chmod to the open handle (fchmod), never to $path. A later
    # pathname replacement cannot redirect this permission change.
    if (!chmod(0600, $fh)) {
        close $fh;
        Irssi::print("nicklist: cannot set FIFO descriptor mode 0600: $!",
            Irssi::MSGLEVEL_CLIENTERROR());
        return;
    }
    @opened = stat($fh);
    if (!@opened || ($opened[2] & 07777) != 0600) {
        close $fh;
        Irssi::print('nicklist: FIFO descriptor permissions failed validation.',
            Irssi::MSGLEVEL_CLIENTERROR());
        return;
    }
    $fh->autoflush(1);

    nicklist_screen_stop(0) if $nicklist_mode == $NICKLIST_SCREEN;
    nicklist_fifo_stop(0) if $nicklist_mode == $NICKLIST_FIFO;

    nicklist_read_settings();
    $nicklist_fifo_fh = $fh;
    $nicklist_mode = $NICKLIST_FIFO;
    $nicklist_cursor_line = 0;
    $nicklist_fifo_prev_width = 0;
    $nicklist_prev_lines = 0;
    unless (nicklist_fifo_write("\033[2J\033[1;1H")) {
        nicklist_fifo_stop(0);
        Irssi::print('nicklist: FIFO initialization failed.', Irssi::MSGLEVEL_CLIENTERROR());
        return;
    }
    nicklist_make();
    Irssi::print("nicklist: FIFO mode enabled ($path, 0600).");
}

sub nicklist_fifo_stop {
    my ($announce) = @_;
    return unless $nicklist_mode == $NICKLIST_FIFO || $nicklist_fifo_fh;

    if ($nicklist_fifo_fh) {
        close $nicklist_fifo_fh;
        undef $nicklist_fifo_fh;
    }
    $nicklist_mode = $NICKLIST_OFF
        if $nicklist_mode == $NICKLIST_FIFO;
    $nicklist_prev_lines = 0;
    nicklist_discard_cached_list();
    Irssi::print('nicklist: FIFO closed.') if $announce;
}

sub nicklist_discard_cached_list {
    nicklist_fit_cancel();
    $nicklist_length = 0;
    %nicklist_activity = ();
    @nicklist_hits = ();
    nicklist_reset_find();
    undef $nicklist_buttons;
    Irssi::timeout_remove($nicklist_rebuild_timer)
        if defined $nicklist_rebuild_timer;
    undef $nicklist_rebuild_timer;
    @nicklist_entries = ();
    %nicklist_by_id = ();
    $nicklist_speaker_id = '';
    undef $nicklist_active_channel;
    $nicklist_channel_key = '';
    $nicklist_scroll_pos = 0;
}

sub nicklist_off {
    if ($nicklist_mode == $NICKLIST_SCREEN) {
        nicklist_screen_stop(1);
    }
    elsif ($nicklist_mode == $NICKLIST_FIFO) {
        nicklist_fifo_stop(1);
    }
}

sub nicklist_scroll {
    my ($amount) = @_;
    return unless $nicklist_active_channel;
    $amount = nicklist_safe_int($amount, 0, -100000, 100000);

    my $max_scroll = nicklist_max_scroll();
    $nicklist_scroll_pos += $amount;
    $nicklist_scroll_pos = 0 if $nicklist_scroll_pos < 0;
    $nicklist_scroll_pos = $max_scroll
        if $nicklist_scroll_pos > $max_scroll;
    nicklist_need_redraw();
}

sub nicklist_command_help {
    my $level = Irssi::MSGLEVEL_CLIENTCRAP();
    Irssi::print('%WNICKLIST SCREEN%w - nick list on the right of GNU Screen.', $level);
    Irssi::print('%WNICKLIST FIFO%w - nick list in a separate terminal through FIFO.', $level);
    Irssi::print('%WNICKLIST OFF%w - disable the active mode.', $level);
    Irssi::print('%WNICKLIST UPDATE%w - refresh the list and settings.', $level);
    Irssi::print('%WNICKLIST SCROLL N%w - scroll the list by N entries.', $level);
    Irssi::print('In GNU Screen on Linux, click the top or bottom arrow to scroll by 10. The numbers show the first and last visible positions.', $level);
    Irssi::print('%W/findnick part%w  Search. %W/nicklist sort rank | activity%w  List colours in Settings > Nicklist.', $level);
    Irssi::print('%WNICKLIST SCREENSIZE%w - readjust the GNU Screen width.', $level);
}

sub nicklist_command_root {
    my ($data, $server, $item) = @_;
    $data = '' unless defined $data;
    $data =~ s/^\s+|\s+$//g;
    if ($data eq '') {
        nicklist_command_help();
        return;
    }
    Irssi::command_runsub('nicklist', $data, $server, $item);
}

sub nicklist_command_update {
    nicklist_read_settings();
    nicklist_make();
}

sub nicklist_command_scroll {
    my ($data) = @_;
    nicklist_scroll($data);
}

sub nicklist_command_screen {
    nicklist_screen_start();
    matrix_setting_str('nicklist_automode', 'SCREEN') if $nicklist_mode == $NICKLIST_SCREEN;
}

sub nicklist_command_fifo {
    nicklist_fifo_start();
}

sub nicklist_command_off {
    nicklist_off();
    matrix_setting_str('nicklist_automode', 'OFF');
}

sub nicklist_command_screensize {
    if ($nicklist_mode == $NICKLIST_SCREEN) {
        nicklist_screen_resize_tick();
    }
    else {
        Irssi::print('nicklist: SCREEN mode is not active.');
    }
}

sub nicklist_signal_unknown_command {
    nicklist_command_help();
}

sub nicklist_signal_window_changed {
    nicklist_schedule_rebuild();
}

# The first window event can precede NAMES. Rebuild as soon as the
# channel is joined, even if a separate WHO never runs or finishes.
sub nicklist_signal_channel_wholist {
    my ($channel) = @_;
    return unless $channel;
    my $current = nicklist_current_channel();
    return unless $current;
    return unless matrix_irc_casefold($channel->{server}, $current->{name}) eq matrix_irc_casefold($channel->{server}, $channel->{name});
    my $current_server = $current->{server};
    my $channel_server = $channel->{server};
    return unless $current_server && $channel_server;
    return unless lc($current_server->{tag} // '') eq lc($channel_server->{tag} // '');
    nicklist_schedule_rebuild();
}

sub nicklist_signal_join_part_kick {
    my ($server, $channel_name) = @_;
    nicklist_schedule_rebuild()
        if nicklist_channel_matches($server, $channel_name);
}

sub nicklist_signal_quit_nick {
    my ($server) = @_;
    return unless $nicklist_active_channel && $server;
    my $active_server = $nicklist_active_channel->{server};
    return unless $active_server;
    nicklist_schedule_rebuild()
        if lc($active_server->{tag} // '') eq lc($server->{tag} // '');
}

sub nicklist_signal_mode {
    my ($channel) = @_;
    return unless $channel && $channel->{server};
    nicklist_schedule_rebuild()
        if nicklist_channel_matches($channel->{server}, $channel->{name} // '');
}

sub nicklist_module_unload {
    nicklist_fit_cancel();
    for my $timer (
        $nicklist_redraw_timer,
        $nicklist_rebuild_timer,
        $nicklist_resize_timer,
        $nicklist_resize_done_timer,
    ) {
        Irssi::timeout_remove($timer) if defined $timer;
    }
    undef $nicklist_redraw_timer;
    undef $nicklist_rebuild_timer;
    undef $nicklist_resize_timer;
    undef $nicklist_resize_done_timer;

    nicklist_screen_stop(0) if $nicklist_mode == $NICKLIST_SCREEN;
    nicklist_fifo_stop(0) if $nicklist_mode == $NICKLIST_FIFO || $nicklist_fifo_fh;

    Irssi::signal_remove('channel destroyed', 'nicklist_channel_gone');
    Irssi::signal_remove('window item changed', 'nicklist_signal_window_changed');
    Irssi::signal_remove('window changed', 'nicklist_signal_window_changed');
    Irssi::signal_remove('channel joined', 'nicklist_signal_channel_wholist');
    Irssi::signal_remove('channel wholist', 'nicklist_signal_channel_wholist');
    Irssi::signal_remove('message join', 'nicklist_signal_join_part_kick');
    Irssi::signal_remove('message part', 'nicklist_signal_join_part_kick');
    Irssi::signal_remove('message kick', 'nicklist_signal_join_part_kick');
    Irssi::signal_remove('message quit', 'nicklist_signal_quit_nick');
    Irssi::signal_remove('message nick', 'nicklist_signal_quit_nick');
    Irssi::signal_remove('message own_nick', 'nicklist_signal_quit_nick');
    Irssi::signal_remove('nick mode changed', 'nicklist_signal_mode');
    Irssi::signal_remove('setup changed', 'nicklist_read_settings');
    Irssi::signal_remove(
        'default command nicklist',
        'nicklist_signal_unknown_command',
    );
    for my $binding (
        [ 'findnick', 'nicklist_command_find' ],
        [ 'nickmenu', 'nicklist_command_menu' ],
        [ 'nicklist sort', 'nicklist_command_sort' ],
        [ 'nicklist',            'nicklist_command_root' ],
        [ 'nicklist update',     'nicklist_command_update' ],
        [ 'nicklist help',       'nicklist_command_help' ],
        [ 'nicklist scroll',     'nicklist_command_scroll' ],
        [ 'nicklist fifo',       'nicklist_command_fifo' ],
        [ 'nicklist screen',     'nicklist_command_screen' ],
        [ 'nicklist screensize', 'nicklist_command_screensize' ],
        [ 'nicklist off',        'nicklist_command_off' ],
    ) {
        Irssi::command_unbind($binding->[0], $binding->[1]);
    }
}

Irssi::settings_add_str('nicklist', 'nicklist_screen_prefix', '\\e[m ');
Irssi::settings_add_str('nicklist', 'nicklist_prefix_mode_op', '\\e[1;37m@\\e[m');
Irssi::settings_add_str('nicklist', 'nicklist_prefix_mode_halfop', '\\e[90m%\\e[m');
Irssi::settings_add_str('nicklist', 'nicklist_prefix_mode_voice', '\\e[90m+\\e[m');
Irssi::settings_add_str('nicklist', 'nicklist_prefix_mode_normal', '\\e[90m \\e[m');
Irssi::settings_add_str(
    'nicklist', 'nicklist_fifo_path', Irssi::get_irssi_dir() . '/nicklistfifo',
);
Irssi::settings_add_str('nicklist', 'nicklist_screen_split_windows', '');

Irssi::signal_add_first('channel destroyed', 'nicklist_channel_gone');
Irssi::command_bind('findnick', 'nicklist_command_find');
Irssi::command_bind('nickmenu', 'nicklist_command_menu');
Irssi::command_bind('nicklist sort', 'nicklist_command_sort');
Irssi::command_bind('nicklist', 'nicklist_command_root');
Irssi::signal_add_first('default command nicklist', 'nicklist_signal_unknown_command');
Irssi::command_bind('nicklist update', 'nicklist_command_update');
Irssi::command_bind('nicklist help', 'nicklist_command_help');
Irssi::command_bind('nicklist scroll', 'nicklist_command_scroll');
Irssi::command_bind('nicklist fifo', 'nicklist_command_fifo');
Irssi::command_bind('nicklist screen', 'nicklist_command_screen');
Irssi::command_bind('nicklist screensize', 'nicklist_command_screensize');
Irssi::command_bind('nicklist off', 'nicklist_command_off');

Irssi::signal_add_last('window item changed', 'nicklist_signal_window_changed');
Irssi::signal_add_last('window changed', 'nicklist_signal_window_changed');
Irssi::signal_add_last('channel joined', 'nicklist_signal_channel_wholist');
Irssi::signal_add_last('channel wholist', 'nicklist_signal_channel_wholist');
Irssi::signal_add_first('message join', 'nicklist_signal_join_part_kick');
Irssi::signal_add_first('message part', 'nicklist_signal_join_part_kick');
Irssi::signal_add_first('message kick', 'nicklist_signal_join_part_kick');
Irssi::signal_add_first('message quit', 'nicklist_signal_quit_nick');
Irssi::signal_add_first('message nick', 'nicklist_signal_quit_nick');
Irssi::signal_add_first('message own_nick', 'nicklist_signal_quit_nick');
Irssi::signal_add_first('nick mode changed', 'nicklist_signal_mode');
Irssi::signal_add('setup changed', 'nicklist_read_settings');

nicklist_read_settings();
nicklist_make();
my $nicklist_automode = uc(Irssi::settings_get_str('nicklist_automode') // '');
if ($nicklist_automode eq 'SCREEN' && length($ENV{STY} // '') && length(nicklist_screen_binary())) {
    nicklist_screen_start();
}
elsif ($nicklist_automode eq 'FIFO') {
    nicklist_fifo_start();
}

}


# Startup/JOIN settle checks geometry and patches content. Only an actual
# theme/config reread invalidates chrome; ordinary joins must not rebuild bars.
sub matrix_stabilize_layout {
    return if $matrix_unloading;
    matrix_with_frozen_refresh(sub {
        netbar_refresh_all() if defined &netbar_refresh_all;
    });
}

sub matrix_run_scheduled_layout_settle {
    $matrix_layout_settle_tag = undef;
    return if $matrix_unloading;
    matrix_stabilize_layout();
}

sub matrix_schedule_layout_settle {
    return if $matrix_unloading;
    Irssi::timeout_remove($matrix_layout_settle_tag)
        if defined $matrix_layout_settle_tag;

    # Debounce channel creation/join signals. With many auto-joined channels,
    # the final rebuild runs only after the last one has settled.
    $matrix_layout_settle_tag = Irssi::timeout_add_once(
        1500,
        'matrix_run_scheduled_layout_settle',
        0,
    );
}

for my $signal ('server connected', 'channel created', 'channel joined') {
    Irssi::signal_add_last($signal, 'matrix_schedule_layout_settle');
}

matrix_with_frozen_refresh(sub {
    matrix_apply_message_timestamp_format();
    matrix_apply_event_formats();
    matrix_stabilize_layout();
});
@matrix_startup_settle_tags = (
    Irssi::timeout_add_once(250,  'matrix_stabilize_layout', 0),
    Irssi::timeout_add_once(1500, 'matrix_stabilize_layout', 0),
    Irssi::timeout_add_once(5000, 'matrix_stabilize_layout', 0),
);
$matrix_dark_tick_tag = Irssi::timeout_add(1000, 'matrix_dark_tick', 0);
matrix_dark_tick();

sub matrix_print_help {
    my $level = Irssi::MSGLEVEL_CLIENTCRAP();
    Irssi::print('%R[%WMATRIX ' . $MATRIX_RELEASE . '%R]%w Commands', $level);
    for my $line (
        '%W/matrix screen on%w  Allow transitions in GNU Screen (default ON).',
        '%W/matrix window%w     Animate channel clicks in the sidebar (default).',
        '%W/matrix join%w       Animate joining a channel with %W/join #channel%w.',
        '%W/matrix off%w        Disable transitions.',
        '%W/matrix on%w         Resume the last selected mode.',
        '%WSettings > Away%w  /autoaway reason TEXT | notice TEXT. Use default to reset. Your channel message or /me ends automatic Away.',
        '%WAuto NOTICE%w  Private replies to mentions. Reply to PM is opt-in. The Away report can include unread PMs in Status.',
        '%WSettings > Auto cycle%w  Rejoin once after a kick or cycle when alone without op. Both default off. No guaranteed op.',
        '%W/matrix whois status | active%w  Menus, /wi, /wii and /whois. Local replies in Status (default) or the window that asked.',
        '%WSettings > Appearance > Colours%w  /matrix colours auto | 16 | 256. Auto uses TERM. Forced 256 requires terminal and Screen support.',
        '%W/matrix nickcolors mixed | style | classic | neon | ice | amber | off%w  Mixed spreads colours per channel. Highlights stay native.',
        '%WNick colour%w  Right-click an author or SCREEN nick to override its network colour. Auto clears it. Save the Matrix profile to keep preferences.',
        '%W/nickalign left | right%w  Align nicknames in messages.',
        '%W/nicklist screen%w  Show the GNU Screen nicklist (default). %W/nicklist off%w  Hide it.',
        '%W/inbox%w  PMs and mentions. Click a preview or use %W/inbox 24%w. Close with %W/inbox off%w.',
        '%W/matrix unread%w  Include ordinary channels. %W/matrix next%w  Jump to the next alert.',
        '%W/findnick part%w  Repeat to cycle. %W/findnick%w  Reset. %W/nicklist sort rank | activity%w.',
        '%W/nickmenu nick%w  Nick actions. Public author or SCREEN nicklist: double left-click for PM, right-click for actions. Kick and modes require op and confirmation.',
        '%WIgnore >%w  Toggle PM, channel text, notices, CTCP or actions for this nick on this connection. [x] = ignored. Confirm to apply.',
        '%W/matrix menu%w  Click Menu at the top right of the sidebar. Effects > Channel FX > Mode selects Rain, Stars or Off. Right-click to go back.',
        '%WSystem > Logs%w  Toggle Logging here. /matrix logs on | status. Global, separate from profiles. Private text files in the Irssi matrix/logs directory.',
        '%WLog details%w  ERR = check disk and permissions. Retention deletes old Matrix entries only after confirmation.',
        '%WSystem > Matrix Save Settings%w  Save, load or delete profiles. Green marks the loaded profile. Factory reset replaces only default.',
        '%W/matrix profile save NAME | load NAME | list%w  Names use 1 to 16 letters, numbers, - or _. Last selection loads at startup.',
        '%W/matrix profile autosave on | off%w  Save changes to the active profile only. On creates default on a fresh setup.',
        '%W/matrix profile rename OLD NEW%w  Default is protected from rename and deletion. Deleting the active profile loads default.',
        '%W/matrix profile reset | import%w  Reset loads a fresh default with Auto Save off. Import previews Irssi settings.',
        '%W/matrix style classic | neon | minimal | ice | amber%w  Minimal stops motion.',
        '%W/matrix effect rain | stars | off | on%w  Live channels only. Save your Matrix profile to keep the choice.',
        '%W/matrix stars colour style | green | neon | ice | amber | pink | violet | white%w  Channels and Privacy.',
        '%W/matrix stars brightness soft | normal | bright%w  Peak glow. %W/matrix stars speed slow | normal | fast%w  Twinkle.',
        '%W/matrix stars frequency rare | normal | often%w  New glints. %W/matrix stars density light | normal | heavy%w  Count.',
        '%W/matrix stars on | off | status%w  Tuning Stars does not change Rain or start a paused effect.',
        '%W/rain colour style | green | neon | ice | amber | pink | violet | white%w  Channels and Privacy.',
        '%W/rain speed slow | normal | fast%w  Set Rain speed on channels and in Privacy.',
        '%W/rain light | normal | heavy%w  Set stream density. %W/rain on | off | status%w  Control Rain.',
        '%W/matrix privacy on | off%w  Mask chat and block submissions. Local input and network totals remain visible. Privacy does not pause logging.',
        '%WNotifications%w  New private messages per network since locking. Unlock resets these counters.',
        '%W/matrix privacy effect rain | stars | off | on%w  Use the current style. Off keeps the clock and date. On resumes the last effect.',
        '%W/matrix doctor%w  Local display checks. %W/matrix motion off | on%w  Pause or resume all MATRIX effects.',
        '%WChannel%w  Click to open, drag to swap. Click %GP%w to pin, %GM%w to mute, %GH%w to hide. Click again to undo.',
        '%W/matrix controls full | off%w  Show P M H controls or hide them (default).',
        '%W/pmclear nick | all%w  Clear unread PM alerts without closing chats.',
        '%W/hide 24 26%w  Mask channel names and topics for screenshots. Chat and nicks stay visible.',
        '%W/unhide 24%w  Restore a channel by its current number. %W/unhide all%w  Restore all.',
        '%W/pin 24%w  Pin a channel in its network. %W/unpin 24%w  Remove the pin.',
        '%W/collapse IRCnet2%w  Click [-] to fold, [+] or %W/expand IRCnet2%w to expand. A blinking + means unread PMs or mentions.',
        '%W/mute 24 30m%w  Mute for a duration (s, m, h, d). %W/mute #channel%w  Mute until %W/unmute 24%w.',
        '%WMenu > Messages%w  Close read PMs keeps unread conversations. Close all PMs includes unread ones. Both apply to all networks.',
        '%WMenu > Messages > Msg Guard%w  /prvguard status | on | off | unlock | purge. Unlock resets blocks. Purge closes all PMs on all networks.',
        '%W/prvguard ctcp off | limit | strict | block%w  Choose the CTCP protection level.',
        '%WLeft Shift%w  Hold while selecting or pasting text in your terminal.',
    ) {
        Irssi::print($line, $level);
    }
}

sub matrix_command_help {
    matrix_print_help();
}

Irssi::command_bind('matrixhelp', 'matrix_command_help');

sub matrix_print_loaded {
    Irssi::print(
        '%R[%WMATRIX ' . $MATRIX_RELEASE
        . '%R]%w loaded  %W/matrixhelp%w  %Uhttps://matrix.ipv4.pl%U%n',
        Irssi::MSGLEVEL_CLIENTCRAP(),
    );
}

sub matrix_remove_top_level_callbacks {
    Irssi::signal_remove('setup changed', 'matrix_dark_before_setup');
    Irssi::signal_remove('setup changed', 'matrix_dark_after_setup');
    matrix_dark_after_setup();
    Irssi::signal_remove('channel topic changed', 'matrix_topic_changed');
    Irssi::signal_remove(
        'setup reread',
        'matrix_schedule_event_formats_reapply',
    );
    Irssi::signal_remove(
        'theme created',
        'matrix_schedule_event_formats_reapply',
    );
    for my $signal (
        'window changed',
        'window changed automatic',
        'window item changed',
        'window item server changed',
        'server connected',
        'server disconnected',
    ) {
        Irssi::signal_remove($signal, 'matrix_redraw_prompt_context');
    }
    Irssi::signal_remove(
        'server disconnected',
        'matrix_query_hostmask_server_disconnected',
    );
    for my $signal ('server connected', 'channel created', 'channel joined') {
        Irssi::signal_remove($signal, 'matrix_schedule_layout_settle');
    }

    Irssi::command_unbind('matrixformats', 'matrix_command_formats');
    Irssi::command_unbind('nickalign',     'matrix_command_nickalign');
    Irssi::command_unbind('matrixhelp',    'matrix_command_help');
}

sub UNLOAD {
    return if $matrix_unload_started;
    $matrix_unload_started = 1;
    matrix_log_shutdown();
    matrix_name_end();
    matrix_auto_cancel();
    matrix_auto_commit();
    Irssi::timeout_remove($matrix_author_timer) if defined $matrix_author_timer;
    undef $matrix_author_timer;
    matrix_cycle_stop();
    %matrix_whois_pending = ();
    $matrix_unloading = 1;
    matrix_privacy_release();
    matrix_cancel_paint();
    matrix_cancel_unlock();
    matrix_overlay_stop();
    matrix_privacy_entry(0) if $matrix_privacy;
    matrix_privacy_restore();
    $matrix_privacy = 0;
    matrix_capture_native_changes() unless $matrix_bindings_suspended;
    for my $binding (matrix_visual_signals()) {
        Irssi::signal_remove($binding->[0], $binding->[1]);
    }
    %matrix_pm_last_incoming = ();
    %matrix_pm_last_chat = ();
    %matrix_pm_recent = ();
    %matrix_pm_page_offset = ();
    %matrix_visual_pending = ();
    %matrix_mentions = ();
    Irssi::timeout_remove($matrix_visual_expire_timer) if defined $matrix_visual_expire_timer;
    undef $matrix_visual_expire_timer;
    %matrix_visual_waiting_query = ();
    matrix_remove_top_level_callbacks();

    Irssi::timeout_remove($matrix_dark_tick_tag) if $matrix_dark_tick_tag;
    Irssi::timeout_remove($matrix_bottom_rows_redraw_tag)
        if defined $matrix_bottom_rows_redraw_tag;
    Irssi::timeout_remove($matrix_layout_settle_tag)
        if defined $matrix_layout_settle_tag;
    Irssi::timeout_remove($matrix_event_formats_reapply_tag)
        if defined $matrix_event_formats_reapply_tag;
    for my $timer (@matrix_startup_settle_tags) {
        Irssi::timeout_remove($timer) if $timer;
    }
    @matrix_startup_settle_tags = ();
    undef $matrix_dark_tick_tag;
    undef $matrix_bottom_rows_redraw_tag;
    undef $matrix_layout_settle_tag;
    undef $matrix_event_formats_reapply_tag;

    eval { nicklist_module_unload(); };
    Irssi::print('matrix cleanup warning: ' . $@) if $@;
    eval { pmu_module_unload(); };
    Irssi::print('matrix cleanup warning: ' . $@) if $@;
    eval { guard_module_unload(); };
    Irssi::print('matrix cleanup warning: ' . $@) if $@;
    eval { prvs_module_unload(); };
    Irssi::print('matrix cleanup warning: ' . $@) if $@;
    eval { clients_module_unload(); };
    Irssi::print('matrix cleanup warning: ' . $@) if $@;
    eval { netbar_module_unload(); };
    Irssi::print('matrix cleanup warning: ' . $@) if $@;

    # Remove script-owned configuration nodes as well as hiding the rows.
    # Saving after UNLOAD must not retain bars whose callbacks no longer exist.
    matrix_disable_owned_statusbars(1);

    # Restore formats/settings only after MATRIX's setup-changed listeners and
    # module timers have been removed. This prevents cleanup from immediately
    # rebuilding the interface which is being dismantled.
    matrix_restore_event_formats();
    matrix_restore_message_timestamp_format();

    matrix_profile_restore_original();
    # Restore a usable pre-load native layout, or Irssi defaults when the
    # snapshot contains a saved MATRIX layout or an earlier empty statusbar.
    matrix_restore_saved_statusbars();
    Irssi::command('^redraw');
}

for my $binding (matrix_visual_signals()) {
    if ($binding->[2]) {
        Irssi::signal_add_first($binding->[0], $binding->[1]);
    }
    else {
        Irssi::signal_add_last($binding->[0], $binding->[1]);
    }
}
matrix_cycle_settings();
matrix_log_boot();
matrix_print_loaded();
matrix_profile_announce();
netbar_matrix_schedule_startup();
matrix_overlay_sync();

1;
