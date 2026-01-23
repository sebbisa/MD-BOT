function average(submissions_array){
    return submissions_array.reduce((acc, curr) => acc + Number(curr["score"]), 0) / submissions_array.length
}

function standard_deviation(submissions_array){
    var mean = average(submissions_array)
    var arr_sq = submissions_array.map((k) => {
        return (Number(k["score"]) - mean) ** 2
    })
    var sum = arr_sq.reduce((acc, curr) => acc + curr, 0)
    return Math.sqrt(sum / submissions_array.length)
}


module.exports = {average, standard_deviation}