# Host supplies its pinned Nixpkgs package set; this is an application closure.
{ pkgs }:
let
  c = pkgs.cudaPackages_12_9;
in
pkgs.buildEnv {
  name = "heimgewebe-asr-native-runtime";
  paths = [
    (pkgs.lib.getLib c.libcublas)
    (pkgs.lib.getLib c.cudnn)
    (pkgs.lib.getLib c.cuda_cudart)
    (pkgs.lib.getBin pkgs.ffmpeg-headless)
  ];
  pathsToLink = [ "/lib" "/bin" ];
}
