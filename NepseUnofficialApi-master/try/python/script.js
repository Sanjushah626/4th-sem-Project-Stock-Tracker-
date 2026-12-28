async function loadCompanies() {
    let response = await fetch("getMarketData.php");
    let companies = await response.json();

    let tbody = document.querySelector("#companyTable tbody");
    tbody.innerHTML = "";

    companies.forEach(c => {
        let row = `<tr>
            <td>${c.companyName}</td>
            <td>${c.symbol}</td>
            <td>${c.sectorName}</td>
            <td>${c.instrumentType}</td>
            <td><a href="${c.website}" target="_blank">${c.website}</a></td>
        </tr>`;
        tbody.innerHTML += row;
    });
}

loadCompanies();
