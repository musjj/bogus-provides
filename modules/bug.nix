{ inputs, denTest, ... }:
{
  flake.tests.bogus = {

    test-something = denTest (
      {
        den,
        foobar,
        igloo, # igloo = nixosConfigurations.igloo.config
        tuxHm, # tuxHm = igloo.home-manager.users.tux
        ...
      }:
      {
        imports = [ (inputs.den.namespace "foobar" true) ];

        # replace <system> if you are reporting a bug in MacOS
        den.hosts.x86_64-linux.igloo.users.tux = { };

        # do something for testing
        den.aspects.tux.user.description = "The Penguin";

        foobar.foo.provides.bar = den.lib.parametric { };

        den.aspects.tux.includes = [ foobar.foo._.bar ];

        expr = igloo.users.users.tux.description;
        expected = "The Penguin";
      }
    );

  };
}
