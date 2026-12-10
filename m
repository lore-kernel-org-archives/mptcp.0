Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874582;
	b=cPYUJURxwYaBsrsYaQpz6MvsQadN/0RWXsXkiroNUHcLpZLAdLLxVkat95YHDTY9+HcI
	 ranVKSWGWls9au9c+GyunaXVlDoBqJqizUbBifqQc32IHGmtUHv/Wohk3ucap7YIJBV75
	 fCSg1lX7mgI2ODGGKOn58Yshy7s/OBZZVmgw4inLviMOeyi7XQlAU2X55AR7zuXB7VACz
	 D0hP53rRMEoDU3JL5jicslJBLs2PecKRBEIb2BZvoh24oCyXWX3E9bImHBJ3rpprzGE6P
	 YS6saIMt+ZOLIBp+9gMEgUBWNlFJmpWWzvSdWvxB6TnOw7+/aASP9/hZFDHuoDE8bww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yzvd0/BVVBwslu7OMHgecFwTNXf38dEC5DRB8iIWUGg=;
	b=Z2HdWvDWxxTkPGQc1T7oJ3gIuj+4terNGzaHExsVOCvtbZJuffR2tK4bKt1x4AhE5POL
	 cCMVh6p55AvB+hgriI+bAQU45GLDHGjpb5cu14u/B71C1elHftL5wcq/UyEEVs1i0rkN/
	 hsICYraIqRzwc3nbj6ND5JTs8kYFyvOPEtu9g+gMtBl/32Gc0jL1io9+hrmvWwiJ98Nxr
	 TKGQQV9w77/UYZjWU8GylALTvekcriRVe98OtnQunCdChgAh+Q2ErKn1uxcJ3T0cV9Gzr
	 n1zHEmIyHTuj+zDuK2OELZDK6hWLH7qshdA6TBUtcCYJ8RM2WEX3gqwF+jqEhta6m5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhdsoWBG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F40606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhdsoWBG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10D321F0092B;
	Thu, 10 Dec 2026 03:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874582;
	bh=Yzvd0/BVVBwslu7OMHgecFwTNXf38dEC5DRB8iIWUGg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QhdsoWBGFou617VXviwT3pLfQEyYqMT9Coa8t8awjGllbmaht3VdwITL1h7Uy1JKy
	 91dycMyLT7ggIIk+so4jilTv/qfJJrZsGaM2bffJuvwBDHVHiZBJ3zccDskvsIWW72
	 e1DLMfbYCR1XB8Z77LTmVZD9zm2OcNDh9bAjA3ozuM0ws0oFG/Al0BhXW4Yt+U6NF1
	 zBPHMkr17J/k7tIv5amWAGu/5pPvSG3rCOhza4mOB1MEeqTu4oGWEJ6cSlKhh7O4/5
	 6vnsMgp4HAKOhktYYaDyF+PS7iYaWZSHIoefrXznZ+44czoxjCBoKPiNDGt0NB6kYN
	 a9qjnjcbQAY0A==
Message-ID: <sashiko-outbox-260111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v15 13/14] mptcp: forward ICMP errors to the
 msk error queue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <431f4a13245ec426ab1078f62f8f16b34c275a4e.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
 <431f4a13245ec426ab1078f62f8f16b34c275a4e.1796872674.git.tanggeliang@kylinos.cn>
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
Date: Thu, 10 Dec 2026 03:49:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: commit message contradicts mptcp_setsockopt() RECVERR
  fallback handling
--

commit 93ca4e301edf70473654f6141b3add68f5bea690
Author: Geliang Tang <geliang@kernel.org>

mptcp: forward ICMP errors to the msk error queue

This commit forwards SO_EE_ORIGIN_ICMP and SO_EE_ORIGIN_ICMP6 records from
the initial subflow's error queue to the parent msk when RECVERR or
RECVERR6 is set on the subflow, and documents this behavior.

> Only the initial subflow sends SYN to the peer that connect() specified,
> so forward its SO_EE_ORIGIN_ICMP/ICMP6 records when the RECVERR option is
> set on the subflow. Reading the option from the subflow also keeps this
> correct after early fallback, when setsockopt() is delegated to it.

[Severity: Low]
Is the fallback rationale in the commit message still accurate?

Commit "mptcp: handle RECVERR setsockopt on the msk during fallback"
excluded RECVERR options from fallback delegation in mptcp_setsockopt():

net/mptcp/sockopt.c:mptcp_setsockopt() {
	...
	if (ssk && !mptcp_opt_is_recverr(level, optname))
		return tcp_setsockopt(ssk, level, optname, optval, optlen);
	...
}

After early fallback, RECVERR setsockopt() calls are still handled by
mptcp_setsockopt_recverr(), which updates both the parent msk and the
subflow rather than delegating directly to the subflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796872674.gi=
t.tanggeliang@kylinos.cn?part=3D13
