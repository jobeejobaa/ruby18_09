require 'rubygems'
require 'nokogiri'  
require 'open-uri'

page = Nokogiri::HTML(URI.open("https://coinmarketcap.com/"))


all_crypto_name = page.xpath('//*[@id="__next"]/div[2]/div[2]/div/div[1]/div/div[2]/div[3]/div/table/tbody/tr[1]/td[2]/div/a[1]')
puts all_crypto_name

all_crypto_price = page.xpath()



cryptos = []
cryptos.each do |all_crypto_name, all_crypto_price| 
  crypto_name = all_crypto_name.text.strip # Enlève les espaces inutiles
  crypto_price = all_crypto_price.text.strip # Enlève les espaces inutiles
  cryptos << { crypto_name =>  crypto_price }
end
puts cryptos