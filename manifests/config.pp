class tomcat::config inherits tomcat {
    
    file { $::tomcat::config_path :

        content => template('tomcat/tomcat9.erb'),
        mode => $::tomcat::mode,
        owner => $::tomcat::user,
        group => $::tomcat::group,
        notify => Service[$::tomcat::service_name]
    
    }

    file { $::tomcat::service_path :
        content => template('tomcat/tomcat9.service.erb'),
        mode => $::tomcat::mode,
        owner => $::tomcat::user,
        group => $::tomcat::group,
        notify => Service[$::tomcat::service_name],
    
    }

}