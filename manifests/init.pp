class tomcat (


     $user = $tomcat::params::user,
     $mode = $tomcat::params::mode

) inherits tomcat::params {


    include tomcat::install
    include tomcat::service
    include tomcat::home
    include tomcat::config
}