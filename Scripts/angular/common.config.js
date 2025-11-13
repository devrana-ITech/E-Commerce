


var servAppCl = angular.module('servAppCl', []);


servAppCl.value('baseUrl', 'http://103.94.135.200/buet_api/api/');
//servAppCl.value('baseUrl', 'http://localhost:12857/api/');

var dirApp = angular.module('directivesApp', []);

dirApp.directive('ncgRequestVerificationToken',
[
    '$http', function($http) {
        return function(scope, element, attrs) {
            $http.defaults.headers
                .common['RequestVerificationToken'] = attrs.ncgRequestVerificationToken ||
                "no request verification token";
        }
    }
]);