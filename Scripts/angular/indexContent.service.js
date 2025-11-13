


servAppCl.service('indexContentService', ['$resource', '$q', 'baseUrl',
    function ($resource, $q, baseUrl) {
        var baseUrl1 = baseUrl + 'BannerDisplay';
        baseUrl += 'ContentDetailFront';
        var getAllCoantentDetailFront = function (typeId) {
            var defer = $q.defer();
            var resource = $resource(baseUrl + "/NoticesFrontIndex?type=" + typeId);
            resource.get(function (response) {
                defer.resolve(response);
            }, function (error) {
                return defer.reject(error);
            });
            return defer.promise;
        }
        var getAllBannerInfoes = function () {
            var defer = $q.defer();
            var resource = $resource(baseUrl1);
            resource.get(function (response) {
                defer.resolve(response);
            }, function (error) {
                return defer.reject(error);
            });
            return defer.promise;
        }
        //var getAll = function (filterObj) {
        //    var defer = $q.defer();
        //    var url2 = baseUrl + "/forAll";
        //    var resource = $resource(url2, { filterSort: filterObj });
        //    resource.get(function (response) {
        //        defer.resolve(response);
        //    }, function (error) {
        //        return defer.reject(error);
        //    });
        //    return defer.promise;
        //}
       return {
           getAllCoantentDetailFront: getAllCoantentDetailFront,
           getAllBannerInfoes: getAllBannerInfoes
           
        };

    }]);