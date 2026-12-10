Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886452;
	b=AhrJW0o1h5TZ3hmh7NL8vFcBR43GiQjK7dvzc31hrpfnwWCO5aQPOvoXuZWgcvowaVZL
	 SITpDMKeRCxM5J0xhtcyzn4QLqrvMkmUm3NAX7a4feCT1Bidz4Gp/P5ITiim6PSF/ebXn
	 B0gguYwhds49UivPc5prcd/Dl21PvyDAZaFn4HpJ5yfYh0h0lJh55QsRIOMgCG/IWBxcX
	 rfVOyN4GoGbbVF5V2VFzHEl9vrq+2vuCh9e+sBtlXas+2A7MF52Nn89qeYT5AAmxxMslD
	 bWJQ78WAjqj7Xf+JWEq077D0Ia4bP/tuGvf1WX14C4HNMeGGgvVbdMQhJMr6SkU0Pvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886452;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PQ4wGNLVWItZTA3uzhKLlV0H6/tTdUduzZuxIlRuciU=;
	b=P60HCtuO5ArjUnENxhC+ptdtV3FDknUojTXvas0UZYa3MDZlWq8OQwakLpCIp++mTZq1
	 Nxv2+UstQoMK8IY+YgvgrgJRZBWTMjUjjCcLPlwWGgMDBCmu6MpPUH3gum6H7I3CdbiO+
	 w+V54uL65xeslBEkY28PR2VknEHuCNY12PrjOMCdw16gHoAjgppLpicLHw6OZqXPEckLs
	 5IrFlZxr0yjkxQJ9S0goytMle553+ITBsv4OlBRUIpfE/arifpe4f4AXHcDUtOAEsxJH3
	 7ivvaCg2OnvFCyd7OiteKYyGGSvCQKAZM8N6qQpDbepvkdk3/noXMJqnseLfmWIye1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4lxQ0H4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC823606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 07:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4lxQ0H4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BA751F00936;
	Thu, 10 Dec 2026 07:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886451;
	bh=PQ4wGNLVWItZTA3uzhKLlV0H6/tTdUduzZuxIlRuciU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=O4lxQ0H4DhaCaeNbzrGBmJGYwJH2J0/TgeILMWf7WkXXJWn6O91H6ig/qEQvxUe4C
	 SRJ/V0T+W4P9yKSiIZYzliupOB3rdKr0RJlar6MFxA78iVd9P7NZmLKG0YNuOKGxtv
	 oTwbzCtRq0iGSIiDW5pI6lCOdGExf5ATuhE6jd6RnHiR3VGPcTKNPg3eWpObQmMBO1
	 Ez3y9Dm6HMTb5hpul0mp85cUNtGuUAGGjp9QrlgNPG2mX+zzlvzv98OORV1UR9LKfB
	 3zQCKupv8QZYOKQl7j5UV3CaNacqzg3LpBmJsAQmITfmd+TdGmqrqQoDWfZc+Aaff1
	 Rg1KBCJkgxhmQ==
Message-ID: <sashiko-outbox-260374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v16 08/12] mptcp: fix RECVERR disable racing
 with errqueue splice
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <11cd29508c03901e4d0bc68f2467a1db0e944ab5.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
 <11cd29508c03901e4d0bc68f2467a1db0e944ab5.1796884991.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:07:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: inaccurate Fixes trailer for RECVERR purge before ICMP
  forwarding
--

commit 7a5e763e37bab1a959cbe1bc637e4a88efdfb7e2
Author: Geliang Tang <geliang@kernel.org>

> mptcp: fix RECVERR disable racing with errqueue splice
>
> mptcp_setsockopt_recverr() purges the msk error queue before taking
> lock_sock(), but the subflow RECVERR bits are cleared later. In
> between, a softirq error report can still splice an error skb to the
> msk, leaving a stale error after IP_RECVERR/IPV6_RECVERR is disabled.
>
> Purge the msk error queue again after the subflow sync, under
> lock_sock(). Softirq splices are deferred while the socket is owned,
> and run after the purge with the subflow bits already cleared.
>
> Fixes: 4166a0722a9a ("mptcp: propagate RECVERR sockopts to subflows")
> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
Does the race described here exist at 4166a0722a9a ("mptcp: propagate
RECVERR sockopts to subflows"), or should the Fixes: trailer be dropped?

At that commit and at this patch, mptcp_errqueue_skb_forwardable() only
forwards SO_EE_ORIGIN_TIMESTAMPING skbs from subflows, and
skb_errqueue_purge() skips both SO_EE_ORIGIN_TIMESTAMPING and
SO_EE_ORIGIN_ZEROCOPY.

No skb that skb_errqueue_purge() can remove reaches msk->sk_error_queue
until commit "mptcp: forward ICMP errors to the msk error queue" later
in the series.

Keeping this Fixes: trailer in net/mptcp/ will queue a no-op change for
automated -stable backporting.  Consider dropping the Fixes: tag and
updating the commit message for ICMP error forwarding preparation, or
folding the change into that later commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796884991.gi=
t.tanggeliang@kylinos.cn?part=3D8
