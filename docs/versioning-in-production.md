# Versioning in production

As said in [Hosting Restrictions][], there is no how to access the environment of the host machine, so it is impossible to install and use source code managers (like Git) to administrate what version of the application will be available to users. In addition to it, the hosting service does not available a tool to do it. (It is bad because it becomes hard to update and rollback the application version without to down it momentarily.)

Happily it is possible to use Htaccess files to override some directives defined in the global `httpd.conf` file (that also is inaccessible), this allows that they may be used to determinate which version of the application is enable — from now, this simple solution will be called of *"Htaccess-Based Versioning"*.

## How it works

The root directory made available by the hosting service will contain a Htaccess file — the *Root Htaccess* —, which only task is to ensure that only the public content from one of its "neighbor directories" will be accessible to user requests.

These "neighbor directories" are directories that also are located in the root directory; their name refers to a version of the application (like `1.0.0/`) and their content is all application source files of the respective version that they represent.

Ever that it is necessary to change the enabled version of the application, just editing the paths present in the redirection rules from *Root Htaccess* to point to the directory that contains the version that will be on. If it directory does not exist, just uploading it and editing the *Root Htaccess* after the conclusion of the transferring process.

The *Root Htaccess* may be edited through of any text editor tool made available by the hosting service or through of its substitution by a new version of it. (It is important to save or upload *Root Htaccess* only after **all** modification is applied, to avoid unexpected behaviors.)

## Example

### Directory tree

    /
        users/
            2c26b46b/
                1.0.0/
                1.0.1/
                1.0.2/
                1.1.0/
                1.2.0/
                1.2.1/
                .htaccess

### Root Htaccess content

    # NOTE: update version pointer by paths
    #       from redirection rules, before
    #       to deploy new application
    #       versions.
    
    Options -Indexes
    
    ServerSignature off
    
    Require all denied
    
	RewriteEngine On

	RewriteCond %{REQUEST_URI} !^/1.2.1/
	RewriteRule (.*) /1.2.1/$1 [QSA,L]


[hosting restrictions]: ./hosting-restrictions.md
    "Doc.: Hosting Restrictions"
