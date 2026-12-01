{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.nodejs
    pkgs.ffmpeg
    pkgs.yt-dlp
    (pkgs.python3.withPackages (ps: [ ps.openai-whisper ]))
  ];
}
