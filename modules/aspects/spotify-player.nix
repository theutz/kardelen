{
  den.aspects.spotify-player = {
    homeManager = {
      programs.spotify-player = {
        enable = true;

        # No palette: colors come from the terminal, which already runs Rosé
        # Pine / Dawn and follows macOS appearance. Ghostty's Rosé Pine maps
        # Red=love Green=pine Yellow=gold Blue=foam Magenta=iris Cyan=rose
        # White=text Black=overlay BrightBlack=muted. Yellow (gold) is avoided
        # for text: it's ~2:1 contrast on Dawn's background.
        themes = [
          {
            name = "rose-pine";
            component_style = {
              block_title = {
                fg = "Magenta";
                modifiers = ["Bold"];
              };
              border.fg = "BrightBlack";
              playback_status = {
                fg = "Cyan";
                modifiers = ["Bold"];
              };
              playback_track = {
                fg = "White";
                modifiers = ["Bold"];
              };
              playback_artists.fg = "Magenta";
              playback_album.fg = "Blue";
              playback_genres = {
                fg = "BrightBlack";
                modifiers = ["Italic"];
              };
              playback_metadata.fg = "BrightBlack";
              playback_progress_bar = {
                fg = "Green";
                bg = "Black";
              };
              playback_progress_bar_unfilled.bg = "Black";
              current_playing = {
                fg = "Green";
                modifiers = ["Bold"];
              };
              page_desc = {
                fg = "Magenta";
                modifiers = ["Bold"];
              };
              playlist_desc.fg = "BrightBlack";
              table_header = {
                fg = "Blue";
                modifiers = ["Bold"];
              };
              selection.modifiers = ["Reversed" "Bold"];
              like.fg = "Red";
              lyrics_played.modifiers = ["Dim"];
              lyrics_playing = {
                fg = "Magenta";
                modifiers = ["Bold"];
              };
              visualization = {
                low = "Blue";
                mid = "Magenta";
                high = "Red";
              };
            };
          }
        ];

        # Ported verbatim from the hand-edited ~/.config/spotify-player/app.toml.
        settings = {
          theme = "rose-pine";
          client_id = "515046d5c3e3407d831ba32d01c35e66";
          client_port = 8080;
          login_redirect_uri = "http://127.0.0.1:8989/login";
          playback_format = ''
            {status} {track} • {artists} {liked}
            {album} • {genres}
            {metadata}'';
          playback_metadata_fields = ["repeat" "shuffle" "volume" "device"];
          notify_timeout_in_secs = 0;
          tracks_playback_limit = 50;
          app_refresh_duration_in_ms = 32;
          playback_refresh_duration_in_ms = 0;
          page_size_in_rows = 20;
          # Nerd Font Material Design glyphs (md-play, md-pause, md-heart,
          # md-alpha_e_box) for a uniform look.
          play_icon = "󰐊";
          pause_icon = "󰏤";
          liked_icon = "󰋑";
          explicit_icon = "󰬌";
          border_type = "Plain";
          progress_bar_type = "Rectangle";
          progress_bar_position = "Bottom";
          genre_num = 2;
          cover_img_length = 9;
          cover_img_width = 5;
          cover_img_scale = 1.0;
          enable_media_control = false;
          # Used as a remote for the Spotify desktop app, which plays the audio
          # and handles media keys. Without its own librespot device the TUI
          # skips the ~1-2s Spotify connect and draws right away.
          enable_streaming = "Never";
          enable_audio_visualization = false;
          enable_notify = true;
          enable_cover_image_cache = true;
          notify_streaming_only = false;
          seek_duration_secs = 5;
          sort_artist_albums_by_type = false;
          volume_scroll_step = 5;
          enable_mouse_scroll_volume = true;

          notify_format = {
            summary = "{track} • {artists}";
            body = "{album}";
          };

          layout = {
            playback_window_position = "Top";
            playback_window_height = 6;
            library = {
              playlist_percent = 40;
              album_percent = 40;
            };
          };

          device = {
            name = "spotify-player";
            device_type = "speaker";
            volume = 70;
            bitrate = 320;
            audio_cache = false;
            normalization = false;
            autoplay = false;
          };
        };
      };
    };
  };
}
