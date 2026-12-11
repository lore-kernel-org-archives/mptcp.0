Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022606;
	b=gWsK4i18BV4VdjrCqRWI/PezRVHESR6m+7v8aYary2/XVxmEjFImOShaJ63Cnjl4RkNe
	 L0aTLf/fKnTrZuT97XE6wWxXOQU+c66MMBf86/nRffP0vkvyv5bRSqmXUFYyTF4Nwhi9t
	 VFL0SyhqbEuUdaFuLHUQ219bllT/88nrNjwp6t37C+B0jfgb7EqgFQE/kGasFZT0SWr91
	 YFMhDcPcTqbJY+pLQTx5lC+Ps3iL310bciocaoloLbGTKkx4CTl03Pe08aOzQ9KrEHcRS
	 Cwa26xTMlcA+FEZHRNeYNmRUTwGpdOHkBKYWTnGjH3w5HZQXsY0jD+bE0FLumfSkbQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022606;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=57Hi+umuWcwJap2H6aVoYBPvsqbiPZS8yD7G65RlZ6I=;
	b=4nLORvkgmhzCf0BVxio45CFdNC2ZWFei9M4aOmBQpRhRFIazDnwNevanyOCelDabBX/H
	 kOtKqzbsyoG24TP9Hr5IewR3K1alA//pW0CZHYqPKOSWZNGm+x8TFwbBOEvVHdt4CsrH9
	 EWAHGYEyr3xy3PYcxXMjHpuBf+EG//+OJlRVC1KNH0i4x9TUAjsNdzklKwPnubdbWgZgx
	 svnt4CZ6oTdvLnD9WIwH8C1GSVviOIrLwM74+OFtd6OnOiOjd/EIaPmHoVz+TyODvHUPV
	 nlTEgKs3JVwmI8/6Zd6lJtYMvkwHviOMLj2ObzUMyBTFpVYbpHG5tOfUybizXlL1wew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8+becFl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43822606A31A
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8+becFl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA1BF1F01562;
	Fri, 11 Dec 2026 20:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022606;
	bh=57Hi+umuWcwJap2H6aVoYBPvsqbiPZS8yD7G65RlZ6I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Y8+becFlXyGDSmICV5XbCMdt9evgLNptf8RtiDPZdPKpZsbJOcso+Ktl0Ij7Yyyjt
	 NdEshK54jXTCnjThIYDembGfBiszBQm30Hfq5QCWtR09raNBy5pkDAIkyUhEY7bC5u
	 RZVUilnoEy9kHvEXLndv9gA5oa6ReqDSmXrlNbdtWAFJCzPcKpCGcn0z0ghCAD452N
	 pg3oZAJhIr1jLAYTRzswnU2hgA1DQmOVC/14bGfqoy8QVTOZi/S90bznIWmkFEihER
	 u2b9tNCCOtmHRLoRL6NdFwqdzOv1ZvbtTKJ93m9MFkAyurB0fPzGNTnVi4erBJ5zCt
	 0Ot34tb0B5lSA==
Subject: Re: [PATCH mptcp-next v16 01/12] mptcp: use local variables tp and
 subflow in sendmsg_frag
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:45 +0000
Message-ID: <179702260545.3145.16981877559700626339@kernel.org>
In-Reply-To: <adc857a72e13e266c9e0c0744c4287f99d0fa6c6.1796884991.git.tanggeliang@kylinos.cn>
References: <adc857a72e13e266c9e0c0744c4287f99d0fa6c6.1796884991.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In commit "mptcp: use local variables tp and subflow in
  sendmsg_frag", the author address does not match the sign-off address.

--

mptcp: use local variables tp and subflow in sendmsg_frag

This commit adds a local tp variable for tcp_sk(ssk) in
mptcp_sendmsg_frag(). It also replaces the remaining
mptcp_subflow_ctx(ssk) calls with the subflow variable that already
exists. The commit message says there is no functional change.

>     Suggested-by: Paolo Abeni <pabeni@redhat.com>
>     Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address doesn't match the sign-off
address. The commit header has:

    Author: Geliang Tang <geliang@kernel.org>

The only sign-off is:

    Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

checkpatch.pl reports this as FROM_SIGN_OFF_MISMATCH. Could a
Signed-off-by with the geliang@kernel.org address be added, or the
author address be changed to match the sign-off?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
