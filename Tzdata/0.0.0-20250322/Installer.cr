class Target < ISM::Software
    module Default
        BuildEnvironment = {"CC" => "gcc"}
        Install = "DESTDIR=%s install"
    end

    def build
        super

        runMakeCommand(path: buildPath, environment: Default::BuildEnvironment)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def prepareInstallation
        super

        destination = stagedPath
        runMakeCommand(arguments: Default::Install % destination, path: buildPath)

        # Only the Timezone component publishes the system's selected zone.
        discardStagedTimezone
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end
end
