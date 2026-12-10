Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874143;
	b=lpmJAPzDK5LXUWNihHLhW8clLkOgva4tDz+EJ3h/2OSUELnvwC4fTf6WHYFMba7U4wKT
	 PxFnO2pAkPFK696OZ9hItZ+qcAn5eMp5DQv9FMOOMBBxyCBIoRiR+VxZ0dsegjfgWAxg+
	 gjvwPMSYILAOqZVYGHauW50aTo+5KArwmROckrKCQIIJ12rLbJyyj0yVbCx0wHNoiUUzR
	 DH5sq/TaKKyxPTq556d2YKO+ZLU9JsYkUAPlG6Kdjt0zzYB3YNS84WXfy8iUW4JiKvpUz
	 nqG4TgF20Qciwz8Zkoj9KA+a6n8sV0ZyOtjoGAFdWOys42MSb08qPeBXblYWziIxUww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IsnQAC7ELxOmOFwqhCOzru5bEJVvLS+Dyt7Ziq4JyI4=;
	b=yYukTJ7z/6e+uzVO4t0rWhBRh99JyjxYCnQCp2+ehHVXB7+fxw0Q2rmSsg8gy/7xQRCF
	 WK6TXbFQBJRPA6o4nh+BKnAVVD9rHlDUOgCORUaUydvy0DOEjgvvZtomLAIE88/F5m78z
	 xh3ebNrHBvPgb3AtDZmd4Pdrw7VgnVlYoSaOj6JBLEH4UN/UaBklXMSVboffy+XrwIR6L
	 eYvTG5HjPImLNtFZqOqpyRPiHa0h5gcjlsqYa7xzrCYMfilfbHbVQf67eQYKVWoZhg2mB
	 wnCIZzM3yKxHmR+9oCucwHVNoZ63lhapkcUG/ZInsr1ot6OO3vccf07sDqBYTqjk+hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIJ08zDD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077CC606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIJ08zDD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84B271F0092B;
	Thu, 10 Dec 2026 03:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874142;
	bh=IsnQAC7ELxOmOFwqhCOzru5bEJVvLS+Dyt7Ziq4JyI4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SIJ08zDD/PH3j4zWggaQBcwrvHr6UimEsPdI38sfwedPyRuku08vwA/dDItUpUgYn
	 JJl+mc54GqBvCocnbETRy4ORIpSruyc48WccInEhUHmaDC51918VZwtOJiA/Kk8dwv
	 S2ievWRZksu5ROJaYkq6Y32RUT8Kictc1UpN1F5LM4Mebzgs70TMMRdlKeI4hIUEaO
	 mIid04brCGs23lafrQ2Gj35eDkCcdCoUn5JiIgdEA4XMNtG9biHJ5wSZ+t0BXvUWCg
	 aHicMG4KBrHnajT62/LtLhlA7bP0w6ZmmCHqJUVPr+AHG+lQ+edLu53zMgyt9UCIGy
	 nCocqa6IiPKhw==
Message-ID: <sashiko-outbox-260104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v15 10/14] mptcp: fix RECVERR disable racing
 with errqueue splice
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <7265ac239bddda8a3ee892414eabd709fecd1c37.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
 <7265ac239bddda8a3ee892414eabd709fecd1c37.1796872674.git.tanggeliang@kylinos.cn>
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
Date: Thu, 10 Dec 2026 03:42:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: Fixes trailer cites non-ancestor commit 61e0ad9e6b45
--

commit 4fff693d306822d84aad0881a82bbc47290519f4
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
> Fixes: 61e0ad9e6b45 ("mptcp: propagate RECVERR sockopts to subflows")
> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
Commit 61e0ad9e6b45 ("mptcp: propagate RECVERR sockopts to subflows") is
not an ancestor of this branch, which breaks automated stable tracking.
Should this reference the commit in this branch's ancestry instead?

  Fixes: 4166a0722a9a ("mptcp: propagate RECVERR sockopts to subflows")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796872674.gi=
t.tanggeliang@kylinos.cn?part=3D10
