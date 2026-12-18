class Target < ISM::SemiVirtualSoftware

    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/etc")

        if option("London")
            makeLink(   target: "/usr/share/zoneinfo/Europe/London",
                        path:   "#{builtSoftwareDirectoryPath}#{rootPath}/etc/localtime",
                        type:   :symbolicLinkByOverwrite)
        end
    end

    def uninstall
        super
    end

end
