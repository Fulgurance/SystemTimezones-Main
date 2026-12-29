class Target < ISM::Software
    module Default
        BuildEnvironment = {"CC" => "gcc"}
        Install = "DESTDIR=%s install"
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath, environment: Default::BuildEnvironment)
    end

    def prepareInstallation
        super

        destination = stagedPath
        runMakeCommand(arguments: Default::Install % destination, path: inSourceBuildPath)

        # Only the Timezone component publishes the system's selected zone.
        discardStagedTimezone
    end
end
