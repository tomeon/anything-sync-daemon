# frozen_string_literal: true

PODMAN_SOCKET = '/run/podman/podman.sock'

if File.socket?(PODMAN_SOCKET)
  "unix://#{PODMAN_SOCKET}".tap do |host|
    %w[CONTAINER DOCKER].map { |p| "#{p}_HOST" }.each do |var|
      ENV[var] = host unless ENV.key? var
    end
  end

  ENV['VAGRANT_DEFAULT_PROVIDER'] = 'docker'
end

# Vagrant captures image building output and only understands the legacy
# format.
ENV['DOCKER_BUILDKIT'] = '0'

Vagrant.configure(2) do |config|
  config.vm.provider :libvirt do |_libvirt, override|
    override.vm.box = 'archlinux/archlinux'
  end

  config.vm.provider :docker do |docker|
    %w[
      -v /sys/fs/cgroup:/sys/fs/cgroup:ro
      --tmpfs /tmp
      --tmpfs /run
      --cap-add SYS_ADMIN
      --security-opt unmask=/proc/*
      --entrypoint /sbin/init
    ].tap do |args|
      args += %w[--device /dev/kvm] if File.chardev? '/dev/kvm'
      docker.create_args = args
      docker.cmd = %w[sleep infinity]
    end

    docker.build_dir = File.expand_path('vagrant/docker/archlinux', __dir__)
    docker.has_ssh = true
  end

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
