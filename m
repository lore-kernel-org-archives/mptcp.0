Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456534;
	b=NnaA7QnfOwWTdDE41tjQyjtEg1nGRpVme/RHSQ+sT2Ban1FFN1DoPBZj4jye+rBxJTax
	 YwyAYdR9XsLzibRhM6CNgQQ39ferx+MRGNAUpRh6x+134eITU6T6a+sb+qp0o8eiZ17vM
	 Gr1yTKI32goU4biTFEig1iezUjptEhOZiKR9qLICmxY9Pt9YjMfQVYRc2IddNfoXqLoDi
	 kpe7m7aAW1NQdOgQrHJHLCTo2ZvmRCgFxHZx4qIOS4t28R9ejMkjAp97HUrkymiQtA4iJ
	 Sz9kGrycRuOx1WeY+sSrYwmyOYhFTKKc9fHcFddQ3z6XLpbdyOeWSUQrP4s9zTKs/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qXbKUYtFc1wbU+US3ikFKEFl2DvkLgv6Z6FG5vDzcWA=;
	b=QzE6beU2X0r+Eheg0qf3oTKm7x50dfEaQgjRPlD9N0sNycx7rBlCo83gs782uYl++Fxa
	 5s82Oy3uiTN3js/HyKpDxEhJlMXmxVKKCDtOvBLYWTLCZYHcKvHtlQBewhKI2NhHyWLnB
	 d7JKxAbw04l6SqEWcfZoWAoNoKF/4mOkmYDh1cslN392IVXa7sojxG3HreEZAjZAmD1FL
	 ARFU8cPhEAMkc/58iM9vbms2cWtbQiLbmb79BD6oj48RWHSMlC0K5gr97Mk9FiAOG/HDp
	 rlxpL3G0VpCQ4j8icAf0xf5Eo6KDhlYymTgMQy30lAd4VnNkRKLD7LuMI3wW5kLRlag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j20KcHw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A1B606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 07:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j20KcHw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCEFC1F0092B;
	Sat,  5 Dec 2026 07:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456534;
	bh=qXbKUYtFc1wbU+US3ikFKEFl2DvkLgv6Z6FG5vDzcWA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=j20KcHw01wRwolvY7LauaHaNKs3HDeJ0/HJnjCrWYj+0bgovHLLADyEEu2ONe3wB5
	 LTQ7/6H3wjw32gkchEah/sPrNslkmYDxCUEzOAWdiPprb2VJRuMExzyu2yeIPP0wSd
	 xMDQ/mREiI0Yu18gksIbxKSkUuvxiq/1j8zASVJaCYfxUg/wTGKfCDD78t896qTRnG
	 iuKFtWV5w37vJCnxoLK6vsN8b09V7btdMqkkn2sa6T3MqYqeMiVf//WnsJwtdQhGXC
	 xpntCc7yDEs05nU9Rz+hcKdAiJe+wYUJS1z/cQKau8zt0JJlJUiqdjBOpfcJz2t1Mg
	 uPpmfFrbo3VIA==
Message-ID: <sashiko-outbox-251242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v12 2/4] selftests: mptcp: sockopt: check
 app_limited
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <39dc13872c6eafe41d7919d32ff1ba9d6fe36046.1796455402.git.tanggeliang@kylinos.cn>
References: <cover.1796455402.git.tanggeliang@kylinos.cn>
 <39dc13872c6eafe41d7919d32ff1ba9d6fe36046.1796455402.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 07:42:13 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: commit message references nonexistent
  msk->app_limited
--

commit fbf82a8dfd82831f855578b60463eb6c0d829fd5
Author: Geliang Tang <geliang@kernel.org>

selftests: mptcp: sockopt: check app_limited

This commit adds an assertion in mptcp_sockopt.c to verify that
tcpi_delivery_rate_app_limited is 1 after a small data exchange when
expect_all_features() is enabled and tcpi_delivery_rate is non-zero.

> The preceding commit evaluates MPTCP-level
> conditions in mptcp_rate_check_app_limited(), stores the result in
> msk->app_limited, and calls tcp_rate_check_app_limited() on each
> scheduled subflow during push.

[Severity: Low]
Does struct mptcp_sock have an app_limited field?

In commit "mptcp: track app-limited state in mptcp_sendmsg",
mptcp_rate_check_app_limited() returns a bool kept in a local variable in
mptcp_sendmsg() (passed via struct mptcp_sendmsg_info) and sets
subflow->check_app_limited instead of storing into msk->app_limited.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796455402.gi=
t.tanggeliang@kylinos.cn?part=3D2
