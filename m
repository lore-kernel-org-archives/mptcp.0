Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874114;
	b=MAfPgg5bDp9+XeyWjPTE9x4qcc5m1s9qo5Xe1mve2/dUD9nvR3NW6c92p5344EhrCeZl
	 9hvb00Fno+yA6bD1JNxfIjQi7B9oA6smuGgxyOc4cwVIcvvovMQfXJsysWmHOid9NSb0h
	 PQevhn9GO/9Xg+OtxEyBc852Gst2djB6av1TLkdJx94LLZd/bkIxB5fAoDmu4hktMWgpJ
	 OvSZaP4xTBead0uNETmWM/+1nd8U+MBD1OaAT1makYbydlA2ltZ2rcbeSbFN5vpnbjPhf
	 dZ0MYhD8eqdkkjTCulcdVIwFUw363BxFXlTxJBwibKto4ZgYFXBRAkh+MPY2RUZl02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WYJRC7Zzl6tSMQF5tbBZZwSBpglR4A1mQTx53Oe651E=;
	b=Qf417rXTAssP6xQpAM6uBRifsX4oEKcvdQeGsdLH6kCJEQtZYeOxjX6Gj6n03w4lQjmY
	 fLaPnYwXmuTBAbm4I81V7qwSNTmEZmxDnds7avRzy59RNU/mwzDPAnFtzk2TOZfOdUnKH
	 a/pqLvHAVuXDIE8BXeHDJn/b3p9kSP8rSWAE2HeKvQth5CZ+ZDWIy48FfPsUn0+2HChJL
	 e1SRf5m0Ojy8P4vY/sDe0XMNuxBdItIdUMH8gJzGBdNeBHJpzfkZuuXt7X8VOCs1TGA5W
	 mH9N8HUWpERdZdKf2IrPUISQJDWeCIojXSdwXLsHjtrP7ccEwLrhGMX2nchDUd/tUKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQi0vBGx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5473B606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQi0vBGx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB861F0092B;
	Thu, 10 Dec 2026 03:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874113;
	bh=WYJRC7Zzl6tSMQF5tbBZZwSBpglR4A1mQTx53Oe651E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kQi0vBGx9ykiwBitvhiBdk3p39weMMM4u0y8uhBCrUY9qv52doOJilF5bNFQ2dANm
	 U7pR3nleSsXCs80K3w2H1sNNw2J+DzqVzQHXD5osPDscbthBt5AgsVxwW+MFAR2XMJ
	 JC6MJR5C5RmJ/RfGbKudcaCyrdSDKsiRtl6Il/g+u8MUAoI+4hVenfwe/02muNHAwO
	 hjRQzxik5kjdR/3237N6fTFLKSNGE6OoHUa+3BpudR6NdioOzk0g64hx9S/AwThQ41
	 l45nj7fdvYSZyQYFYo3Kw4MFUYzE6en53aXOqNIWZhllj4zuLRz6kHF192OPhxLWvG
	 uIfIwxegxLalA==
Message-ID: <sashiko-outbox-260102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v15 11/14] mptcp: handle RECVERR setsockopt
 on the msk during fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <973ed6a4c9c5b5031a0b8b8db38de108d8a43bfb.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
 <973ed6a4c9c5b5031a0b8b8db38de108d8a43bfb.1796872674.git.tanggeliang@kylinos.cn>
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
Date: Thu, 10 Dec 2026 03:41:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: Fixes trailer references non-ancestor commit 61e0ad9e6b45
--

commit 2480f1d802f98217f55474eb3e29475e8723aa4f
Author: Geliang Tang <geliang@kernel.org>

> mptcp: handle RECVERR setsockopt on the msk during fallback
>
> After early fallback, mptcp_setsockopt() delegates every option to the
> subflow. Disabling IP_RECVERR/IPV6_RECVERR then leaves the msk bit set
> and the already-spliced errors on the msk error queue: EPOLLERR stays
> asserted, and a later disconnect/connect syncs the stale bit back to
> the new subflow, losing the disable.
>
> Route the RECVERR options through the mptcp path even in fallback. It
> updates the msk and the single subflow, and purges both error queues.
>
> Fixes: 61e0ad9e6b45 ("mptcp: propagate RECVERR sockopts to subflows")
> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
Commit 61e0ad9e6b45 ("mptcp: propagate RECVERR sockopts to subflows") is not
an ancestor of this commit, so stable backporting and history tooling cannot
resolve it in this branch.  Should the Fixes tag reference the ancestor com=
mit
instead?

  Fixes: 4166a0722a9a ("mptcp: propagate RECVERR sockopts to subflows")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796872674.gi=
t.tanggeliang@kylinos.cn?part=3D11
