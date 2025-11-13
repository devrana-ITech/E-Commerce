


angular.module('indeApp').controller('IndexcontentController', [
    '$scope', '$location', 'indexContentService', function ($scope, $location, indexContentService) {

        var errorFunction = function (error) {
            console.log(error);
        }
        $scope.selected = "1";
        $scope.absUrl = "";
        function init() {
            var absUrl = $location.absUrl();
            $scope.absUrl = absUrl + '/NewsEvent#/contentdetail/';
            console.log(absUrl);
        }
        $scope.getAllGeneralNotices = function () {
            $scope.gNotices = [];
            indexContentService.getAllCoantentDetailFront(1)
                .then(function (response) {
                    if (response.IsSuccess) {
                        $scope.gNotices = response.Data;
                    } else {
                        console.log(response);
                    }
                }, errorFunction);
        }
        $scope.getAllPressRelease = function () {
            $scope.prNotices = [];
            indexContentService.getAllCoantentDetailFront(16)
                .then(function (response) {
                    if (response.IsSuccess) {
                       $scope.prNotices = response.Data;
                    } else {
                        console.log(response);
                    }
                }, errorFunction);
        }
        $scope.getAllRecentNews = function () {
            $scope.rnNotices = [];
            indexContentService.getAllCoantentDetailFront(7)
                .then(function (response) {
                    if (response.IsSuccess) {
                      $scope.rnNotices = response.Data;
                    } else {
                        console.log(response);
                    }
                }, errorFunction);
        }
        $scope.getAllBannerContent = function () {
            $scope.bnContent = [];
            indexContentService.getAllBannerInfoes()
                .then(function (response) {
                    if (response.IsSuccess) {
                      $scope.bnContent = response.Data;
                    } else {
                        console.log(response);
                    }
                }, errorFunction);
        }
        init();
        $scope.getAllGeneralNotices();
        $scope.getAllPressRelease();
        $scope.getAllRecentNews();
        $scope.getAllBannerContent();
    }]);
