Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953132;
	b=rg3ae0VqWCNuoiCbgq2VLPjf5g7N3w58vWFo84l21RfHI5FwjlNStVWo4ryntGu/l9H9
	 xiW0BKlpu3gKcSvfHitUKwR/UlPxTqTXP9BLcS5Ozgt1Zhd6KeEehgykYinJZVTjTYvv7
	 qaKvFdlyNX1Qh6vkSdjlVAXjjmvv+KQalDRpWO0cY56KHRc/UFgvbby4IeQfh61sTymYt
	 BXifn9yMh1rYpfM/jtahslG5hIjFIZewsy/X+DlF1MuJ9hP4DVrYpaUrBqLLyWPKC5QaB
	 9nOcZXW/pYY9pa7WEP0OomOu8no1z2PNCxlQ9EzZ+yCDzAesx/IJIbHIpGRAhj3R15Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0HbAB2u6GA/ZbZkFTrZQOOVnj+wauvOfjT0XtMGIlrI=;
	b=NEA5h7LyABJy60oTXVxBMR9bML4JDw3dLrLqI4s5ycozf8ZNynmIeUydeOsrSGliafEo
	 7VcPrApP1AaWhPBnIh4Ea18GidMDI9JSv4wZJtrmOGdlT3hzCvhxCOglEeup1EE6sl6GD
	 ZeXJOSxNzhD5KdknPcbwVKOukJHCZH2saG8lq9hSzWqrF8xOsE6ZYQb7kenPUUdX79ye7
	 kfcGFjYtIlBMgdxxflA4gPugTijltjkHU2GIpWsIdnRBBwCY0qx9a3IGxr5nL96VGx34C
	 FliVtamypSSFt8+jEe/Ft1pPVNtu1leGLfZWd0dVDMFQAo8RjiL/iHQWYXe9xjYu5kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVgk6ltg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50718606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVgk6ltg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA6981F000D9;
	Tue, 22 Dec 2026 15:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953131;
	bh=0HbAB2u6GA/ZbZkFTrZQOOVnj+wauvOfjT0XtMGIlrI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BVgk6ltgof7/Zj7qMt7/OB5vt9ib3Ic02dFn3XHOGpgGMWgJ3Y5vPaFJ57RCFIPK8
	 Iaw/HofYJZvzNazYFRxwGJ0IFbnqsfHGanLqNWZffz97fXVR6kSsUMiT4+zY5npPEE
	 agnMvIXuX+7yR+a5kYKunCZlWl3obbrmCNrm5Ltug402HZ5dIxv8sL0zlmi7Ko+2UP
	 5j0fa+lODgyo4QTO/b6mGQoaj2DGWMk27Av/4npOXd9T92YO9r0UPVTqirP319/xDS
	 A/ZKKpe+rMZvKV2IPnZ5X3FeF54V/YL3Qvd3Lk7R2rqvgYu3f77pKe+RD5DAJulGMC
	 7F/A+xeBmEOrA==
Message-ID: <sashiko-outbox-284525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v8 12/16] selftests: mptcp: join:
 check userspace PM local addr
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-12-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
 <20261222-mptcp-pm-userspace-id0-case-v8-12-4fe2ae8655ec@kernel.org>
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
Date: Tue, 22 Dec 2026 15:25:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: commit message misstates validated commits and
  Fixes tag
--

commit 9eb79072d834243bad5bdb40abe52a042e84b3dd
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

> selftests: mptcp: join: check userspace PM local addr
>
> Extend two existing subtests to validate the two previous commits:
>
> - "userspace pm add & remove address": the local_addr_used counter
>   should be back to 0 once all the addresses have been removed.
>
> - "userspace pm create destroy subflow": when a subflow cannot be
>   created, the entry linked to its local address should be kept if it
>   was already there before, and removed otherwise.
>
> Without them, these subtests fail with:
>
>   mptcp_info local_addr_used=3D0:0      [FAIL] got 1:0 local_addr_used:lo=
cal_addr_used expected 0:0
>
>   get id 20 addr                      [FAIL] unexpected returned code for=
 'userspace_pm_get_addr ns2-4d0JAb 20', info:
>   netlink error -22 (Invalid argument)
>
> The 'Fixes' tag here below is the same as the one from the previous
> commit: this patch here is not fixing anything wrong in the selftests,
> but it validates the previous fix for an issue introduced by this commit
> ID.
>
> Fixes: 24430f8bf516 ("mptcp: add address into userspace pm list")
> Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

[Severity: Low]
Is the commit message accurate about which earlier commits are validated?

The local_addr_used check validates commit "mptcp: pm: userspace: decrement
local_addr_used when remove", and the connect-error checks validate commit
"mptcp: pm: userspace: keep known addr on connect error".  The commit in
between, commit "mptcp: pm: count re-announced addr only once", is untested.

Also, since userspace PM local_addr_used accounting was introduced in
77e4b94a3de6 ("mptcp: update userspace pm infos"), should this also carry:

  Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-pm-u=
serspace-id0-case-v8-0-4fe2ae8655ec@kernel.org?part=3D12
