
document.addEventListener("turbo:load", () => {
  const $input = $("#address");
  const $results = $("#autocomplete-results");
  const apiKey = document.querySelector("form[data-locationiq-key]")?.dataset.locationiqKey;

  async function fetchSuggestions(query) {
    try {
      const response = await $.ajax({
        url: `https://api.locationiq.com/v1/autocomplete?key=${apiKey}&q=${encodeURIComponent(query)}&limit=5`,
        method: "GET",
        dataType: "json"
      });
      return response;
    } catch (error) {
      console.error("Error fetching autocomplete suggestions:", error);
      return [];
    }
  }

  function renderSuggestions(places) {
    $results.empty();

    if (places.length === 0) {
      $results.hide();
      return;
    }
    console.log(places)

    places.forEach(function(place) {
      const name = place.display_place || place.address?.name || "N/A";
      const sub =  place.display_name || place.display_address;
      const lat = place.lat;
      const lon = place.lon;

      const item = `
        <li class="list-group-item list-group-item-action" 
            data-lat="${lat}" data-lon="${lon}" 
            data-full="${sub}">
          <strong>${name}</strong><br>
          <small class="text-muted">${sub}</small>
        </li>`;
      $results.append(item);
    });

    $results.show();
  }

  $input.on("input", async function() {
    const query = $(this).val().trim();
    if (query.length < 3) {
      $results.hide();
      return;
    }

    const suggestions = await fetchSuggestions(query);
    renderSuggestions(suggestions);
  });

  // When user clicks a suggestion
  $results.on("click", "li", function() {
    const fullAddress = $(this).data("full");
    const lat = $(this).data("lat");
    const lon = $(this).data("lon");

    $input.val(fullAddress);
    $results.hide();

    if ($("#latitude").length && $("#longitude").length) {
      $("#latitude").val(lat);
      $("#longitude").val(lon);
    }
  });

  // Hide suggestions when clicking outside
  $(document).on("click", function(e) {
    if (!$(e.target).closest("#address, #autocomplete-results").length) {
      $results.hide();
    }
  });
});
