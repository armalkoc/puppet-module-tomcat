class tomcat::home inherits tomcat {
    file_line {'tomcat_java_home':
    
        ensure => present,
        path => '/lib/systemd/system/tomcat9.service',
        after => 'JAVA_OPTS',
        line => 'Environment="JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64"'
    }

    file_line {'java_default':
    
        ensure => present,
        path => '/etc/default/tomcat9',
        after => '#JAVA_HOME',
        line => 'JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64',
    
    }
}