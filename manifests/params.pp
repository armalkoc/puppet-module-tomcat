class tomcat::params {

    $user = 'tomcat'
    $group = 'tomcat'
    $config_path = '/etc/default/tomcat9'
    $service_path = '/lib/systemd/system/tomcat9.service'
    $packages = ['tomcat9', 'tomcat9-admin']
    $service_name = 'tomcat9'
    $service_state = running
    $mode = '0644'
    $catalina_home='/usr/share/tomcat9'
    $catalina_base='/var/lib/tomcat9'
    $catalina_tmpdir='/tmp'
    $java_opts="-Djava.awt.headless=true"
    $java_home='/usr/lib/jvm/java-17-openjdk-amd64'
    }