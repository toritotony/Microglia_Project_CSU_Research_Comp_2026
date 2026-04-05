$letters = "b","c","d","e","f","g","h","i","j"
$astro_ld_prob = "0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6", "0.7", "0.8", "0.9", "1.0"
$astro_oxidation_rate = "0.3", "0.7", "1.0"
$apoe_genotype = "3/3", "4/4"

foreach ($letter in $letters) {
    foreach ($m in $astro_ld_prob) {
        foreach ($n in $astro_oxidation_rate) {
            foreach ($o in $apoe_genotype) {
                python -m MicrogliaResearchModel.model `
                    --neuron_to_astro_ld_transfer_prob $m `
                    --astro_ld_oxidation_rate $n `
                    --apoe_genotype $o

                Start-Sleep -Seconds 5

                $o_safe = $o -replace '/', ''
                $n_safe = $n -replace '\.', ''
                $m_safe = $m -replace '\.', ''

                Rename-Item `
                    "C:\Users\wolfe\OneDrive\Desktop\Microglia-Neuron-Astrocyte-Model\results.csv" `
                    "C:\Users\wolfe\OneDrive\Desktop\Microglia-Neuron-Astrocyte-Model\${m_safe}_${n_safe}_${o_safe}_${letter}.csv"

                Start-Sleep -Seconds 1
            }
        }
    }
}