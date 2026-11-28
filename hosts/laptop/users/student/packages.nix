{
  pkgs,
  ...
}:

{
  users.users.student.packages = with pkgs; [
    concessio
    modelio
  ];
}
