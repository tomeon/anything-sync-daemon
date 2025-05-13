Vagrant.configure(2) do |config|
  config.vm.box = 'archlinux/archlinux'

  #if Vagrant.has_plugin?('vagrant-sshfs')
  #  config.vm.synced_folder '.', '/vagrant', type: 'sshfs'
  #end

  # NOTE you should run `vagrant rsync` before provisioning in order to ensure
  # that the files in `/vagrant` on the guest are up-to-date with the files on
  # the host machine.
  {
    init: {
      before: 'test'
    },
    test: {
      run: 'never'
    },
  }.each_pair do |name, opts|
    config.vm.provision name, type: 'shell', **opts do |shell|
      shell.privileged = true
      shell.path = File.expand_path('script/asd-test-provision')
      shell.args = [name.to_s]
    end
  end
end
