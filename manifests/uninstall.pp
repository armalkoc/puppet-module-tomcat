class tomcat::uninstall {

    package { ['tomcat9', 'tomcat9-admin']:

        ensure => absent, 
    
    }

}