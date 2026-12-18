Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.160.73.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620278;
	b=bCN6lol+rmycnoaO++5jNJ//061NhUrdOUYXL/ZO0xuoDr8GV6T/OzN4r3U+8uVV6MES
	 8TdOd+YrJ30Jbtgn8LUtw2MauvzSS6AoOeurxzHYYG3kaz+xEnTYCgOx4H+GKs1RHTmO/
	 HBRLdxYpD4a7y+kvHhyogR/NZgxutDYwC692pi6hjIuNlWaTDKe45dcOl/Xia36ids43Z
	 xaeWRykMh7gTxCysLhigq/V/ILxi/KE+dqau/VNa2xzJhEQgdV3hChvVP/6wyPOIWY7aD
	 +GZuaVZUhvsKdnnj3n4vxIomjKTyA/M51hXIJk9UVDX8Szz1PU7/YdeKq9yw4vZ7SeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620278;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=NehBYEb4b/zf3tlp3ehVN8G2RC+qJUztncV6vkV+1r0=;
	b=Xz5YCzCFzKjM/w7BhT9iIpEQhSRVu/cwt1yOV4QYYIEF/GrBfCdvmuwuRkbc9negY+Ni
	 AG1CFFpnMRM3Mby2j4ceggAvrv6s/HKpYaGiwlXj4v+YPDY62KMYTUql+3jWgh7z54pKH
	 onrrJ6KpXmtUd7DpCchwWg9HWY1HFK5PFo2375hkaMX3+mem5w+rbT7Set9oO6ndQj5RH
	 gy9ruHzrmw1mGfnlU6dpe4HtZnxMGz8assyJ2CO9LGCrQ/NgC4aKjZWfjgi5YnXkQMhSV
	 x2HFXT4LSO9QtjRrheGJENrvlcjKW0rFRU36rFj5bbUeNvzgm5zDLYTdF4Ywp2vURLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=narfation.org;
	spf=pass smtp.mailfrom=narfation.org;
	dkim=pass header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=RXHRquV7;
	arc=none smtp.remote-ip=213.160.73.56
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D341E606A32D;
	Fri, 18 Dec 2026 18:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D341E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=narfation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=narfation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=RXHRquV7
Received: by dvalin.narfation.org (Postfix) id 234AB200C5;
	Fri, 18 Dec 2026 18:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797620268;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NehBYEb4b/zf3tlp3ehVN8G2RC+qJUztncV6vkV+1r0=;
	b=RXHRquV7bhR+GQ7GUao4UdXSvapJsKDvBQwy56oGnB/lA5Sg9eRITSDucGNWXyuW5bunMm
	sE5IzGSFSa8BQuk4ZZjcj3TsD5hZVvbFQYZh10JCmA+fuzV0z0K6/+XeD2MAKoQ1HyfubA
	YnI6vaJqcG+3kkyQMbxe6OOh2nXuJeM=
From: Sven Eckelmann <sven@narfation.org>
To: netdev@vger.kernel.org, Fernando Fernandez Mancera <fmancera@suse.de>
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org,
 Fernando Fernandez Mancera <fmancera@suse.de>, Chuck Lever <cel@kernel.org>,
 Allison Henderson <achender@kernel.org>, Andy Moreton <andy.moreton@amd.com>,
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
 Nagamani PV <nagamani@linux.ibm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Elad Nachman <eladv6@gmail.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Steen Hegelund <Steen.Hegelund@microchip.com>,
 Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com,
 Jiri Pirko <jiri@resnulli.us>, Alex Austin <alex.austin@amd.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Arend van Spriel <arend.vanspriel@broadcom.com>,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>,
 Alexandra Winter <wintera@linux.ibm.com>,
 Aswin Karuvally <aswin@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, Varun Prakash <varun@chelsio.com>,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, Willem de Bruijn <willemb@google.com>,
 Marek Lindner <marek.lindner@mailbox.org>,
 Simon Wunderlich <sw@simonwunderlich.de>,
 Antonio Quartulli <antonio@mandelbit.com>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, Mat Martineau <martineau@kernel.org>,
 Geliang Tang <geliang@kernel.org>, Julian Anastasov <ja@ssi.bg>,
 Jamal Hadi Salim <jhs@mojatatu.com>,
 Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Xin Long <lucien.xin@gmail.com>, "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>,
 Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, Jon Maloy <jmaloy@redhat.com>,
 Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Qingfang Deng <qingfang.deng@linux.dev>,
 Julian Braha <julianbraha@gmail.com>,
 Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 David Disseldorp <ddiss@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Ard Biesheuvel <ardb@kernel.org>, Tim Fuechsel <t.fuechsel@gmx.de>,
 Martin KaFai Lau <martin.lau@kernel.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, Amery Hung <ameryhung@gmail.com>,
 Alyssa Ross <hi@alyssa.is>, linux-rdma@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-arm-kernel@lists.infradead.org,
 linux-net-drivers@amd.com, linux-stm32@st-md-mailman.stormreply.com,
 linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-nvme@lists.infradead.org,
 linux-s390@vger.kernel.org, linux-scsi@vger.kernel.org,
 target-devel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-afs@lists.infradead.org, linux-nfs@vger.kernel.org,
 b.a.t.m.a.n@lists.open-mesh.org, bridge@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 mptcp@lists.linux.dev, lvs-devel@vger.kernel.org, rds-devel@oss.oracle.com,
 linux-sctp@vger.kernel.org, tipc-discussion@lists.sourceforge.net,
 ipsec@lists.linux.dev, linux-security-module@vger.kernel.org
Subject:
 Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to decouple the
 IPv4 stack
Date: Fri, 18 Dec 2026 19:57:34 +0100
Message-ID: <3633795.mvXUDI8C0e@sven-desktop>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
References:
 <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart13802127.O9o76ZdvQC";
 micalg="pgp-sha512"; protocol="application/pgp-signature"

--nextPart13802127.O9o76ZdvQC
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Sven Eckelmann <sven@narfation.org>
Date: Fri, 18 Dec 2026 19:57:34 +0100
Message-ID: <3633795.mvXUDI8C0e@sven-desktop>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
MIME-Version: 1.0

On Sunday, 13 December 2026 15:24:06 CET Fernando Fernandez Mancera wrote:
> Historically the IPv4 protocol has been linked to the core INET
> subsystem. Because shared infrastructure like the TCP/UDP engine,
> routing or INET hashtables live inside net/ipv4/, it has been impossible
> to compile a kernel with only IPv6 support.
> 
> This patch introduces the CONFIG_IPV4 Kconfig symbol, which is set to
> 'def_bool y' for now. This does not allow to completely disable the
> IPv4 stack yet but it lays the necessary build-system work for that
> goal.
> 
> In addition, multiple subsystems Kconfig symbols across networking
> features like tunnels, drivers and filesystems have been adjusted to
> depend on IPv4. Keep on mind that follow-up work is required to convert
> the Kconfig symbol to bool and remove the dependency on IPv4 where it
> makes sense.
[...]
> diff --git a/net/batman-adv/Kconfig b/net/batman-adv/Kconfig
> index 58c408b7a7d9..5c66122c137c 100644
> --- a/net/batman-adv/Kconfig
> +++ b/net/batman-adv/Kconfig
> @@ -33,7 +33,7 @@ config BATMAN_ADV_BATMAN_V
>  
>  config BATMAN_ADV_BLA
>         bool "Bridge Loop Avoidance"
> -       depends on BATMAN_ADV && INET
> +       depends on BATMAN_ADV && INET && IPV4
>         select CRC16
>         select NET_CRC32C
>         default y
> @@ -46,7 +46,7 @@ config BATMAN_ADV_BLA
>  
>  config BATMAN_ADV_DAT
>         bool "Distributed ARP Table"
> -       depends on BATMAN_ADV && INET
> +       depends on BATMAN_ADV && INET && IPV4
>         default y
>         help
>           This option enables DAT (Distributed ARP Table), a DHT based
> @@ -56,7 +56,7 @@ config BATMAN_ADV_DAT
>  
>  config BATMAN_ADV_MCAST
>         bool "Multicast optimisation"
> -       depends on BATMAN_ADV && INET && !(BRIDGE=m && BATMAN_ADV=y)
> +       depends on BATMAN_ADV && INET && !(BRIDGE=m && BATMAN_ADV=y) && IPV4
>         default y
>         help
>           This option enables the multicast optimisation which aims to


For the batman-adv part:

Acked-by: Sven Eckelmann <sven@narfation.org>

---
Regards,
	Sven
--nextPart13802127.O9o76ZdvQC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS81G/PswftH/OW8cVND3cr0xT1ywUCayWCHgAKCRBND3cr0xT1
y0bZAQDwNmZzQ0qYDyqd+BnfX4S2BopY2ueX81qkQ78+6PiCRAEAkyw3deU2nIeR
EgnXtpflhFaps1ck+zvx+PxaBeIiBwI=
=vfnj
-----END PGP SIGNATURE-----

--nextPart13802127.O9o76ZdvQC--



