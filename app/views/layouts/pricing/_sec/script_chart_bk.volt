<script src="assets/js/chart.js"></script>
<script type="text/javascript">

    var randomScalingFactor = function() {
    return Math.ceil(Math.random() * 10.0) * Math.pow(10, Math.ceil(Math.random() * 5));
  };

      var jsonData ={ 
        "quan_1" :[{
           "Date":["Jul-19","Aug-19","Sep-19","Oct-19","Nov-19","Dec-19","Jan-20","Feb-20","Mar-20","Apr-20","May-20","Jun-20"],
           // "District":["Quận 1","Quận 1","Quận 1","Quận 1","Quận 1","Quận 1","Quận 1","Quận 1","Quận 1","Quận 1","Quận 1","Quận 1"],
           "Catergory":["Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng"],
           "Price":[1000,3000,1000,3900,1800,2700,600,500,400,300,2000,100]
        }],
        "quan_2" :[{
           "Date":["Jul-19","Aug-19","Sep-19","Oct-19","Nov-19","Dec-19","Jan-20","Feb-20","Mar-20","Apr-20","May-20","Jun-20"],
           // "District":["Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2"],
           "Catergory":["Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng"],
           "Price":[3000,2000,1000,900,800,700,600,500,400,300,200,100]
        }],
        "quan_3" :[{
           "Date":["Jul-19","Aug-19","Sep-19","Oct-19","Nov-19","Dec-19","Jan-20","Feb-20","Mar-20","Apr-20","May-20","Jun-20"],
           // "District":["Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2","Quận 2"],
           "Catergory":["Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng","Nhà riêng"],
           "Price":[4000,1000,2000,100,1800,2700,3600,6500,4400,2300,1200,1100]
        }],
      };
      
 var config = {
    type: 'line',
    data: {
      labels: [],
      datasets: []
    },
    options: {
      responsive: true,
      title: {
        display: true,
        text: 'Chart.js Line Chart - Logarithmic'
      },
      scales: {
        xAxes: [{
          // display: true,
        }],
        yAxes: [{
          // display: true,
          // type: 'logarithmic',
        }]
      },
      // showLines: false,
    }
  };



    function addDataSet(dps,chart,stt){
        var newDataset = {
        label: stt ,
        borderColor: 'red',
        // backgroundColor: 'red',
        fill: false,
        yAxis : stt,
        data: [],
        borderColor: [colorArr[stt]],
        // borderWidth: 1
        };

        $.each(dps['Price'],function(index, value){
          newDataset.data.push(value);
        });
        var rc = chart.data.datasets.push(newDataset);
        $('.list_added').append('<span class="added">loabel_'+stt+'</span>');
        // chart.update();
    };

function randomColor(){
  var colorR = Math.floor((Math.random() * 256));
  var colorG = Math.floor((Math.random() * 256));
  var colorB = Math.floor((Math.random() * 256));
  return "rgb(" + colorR + "," + colorG + "," + colorB + ")";
}

var colorArr = {
  "quan_1":"#3b517a",
  "quan_2":"#a76b6e",
  "quan_3":"#ceb17d",
};

window.onload = function() {
  var ctx = document.getElementById("chartContainer");
  var chart = new Chart(ctx, config);
  
  selected = 'quan_1';
  dps = jsonData[selected][0];
 
  $.each(dps["Date"],function(index,value){
      chart.data.labels.push(value);
  });
   addDataSet(dps,chart,"Quận 1");
  chart.update();


  $('select[name="value1"]').on('change',function(){
    var vals = $(this).val();
    // console.log(vals);
    var i = 1;
    
    // var ctx = document.getElementById("chartContainer");
    // var chart = new Chart(ctx, config);
    chart.data.datasets = [];
    $.each(vals,function(index,value){
      var title = $('select[name="value1"] option[value="'+value+'"]').html();
        dps = jsonData[value][0];
        addDataSet(dps,chart,title);
        i++;
    });
    chart.update();
  })
};
</script>
