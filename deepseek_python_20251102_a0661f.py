class HiveRibbonRoyalties:
    def calculate_royalties(self, usage_type, user_tier):
        base_rates = {
            'personal_use': 0,
            'research_institution': 5000,  # $5,000/year
            'commercial_application': 25000,  # $25,000/year
            'enterprise_deployment': 100000  # $100,000/year
        }
        return base_rates[usage_type] * self.tier_multiplier[user_tier]