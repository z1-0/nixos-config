{ inputs, ... }:
let
  username = inputs.self.lib.srcTree.data.profile.content.name;
in
{
  users.groups.greeter.members = [ username ];

  services.displayManager.noctalia-greeter.enable = true;
}
