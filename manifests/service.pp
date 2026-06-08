class tomcat::service inherits tomcat {

    service {'tomcat9':
        ensure => running,
        enable => true,
        require => Package['tomcat9', 'tomcat9-admin'],
    
    }
}