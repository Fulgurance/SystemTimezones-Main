class Target < ISM::Software
    module Default
        BuildEnvironment = {"CC" => "gcc"}
        Install = "DESTDIR=%s install"
    end

    def build
        super

        makeSource(path: buildDirectoryPath, environment: Default::BuildEnvironment)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def prepareInstallation
        super

        destination = File.join(builtSoftwareDirectoryPath, rootPath)
        makeSource(arguments: Default::Install % destination, path: buildDirectoryPath)

        # Only the Timezone component publishes the system's selected zone.
        stage = File.join(builtSoftwareDirectoryPathNoChroot, rootPath)
        File.delete?(File.join(stage, ISM::Component::Managed::Default::TimeFile))
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end
end
