Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811708;
	b=m1uCBXwDtDJwgVG3pjZEHuDNOcEWqCBpMwWnbpSucI+D2j1F16j5l61qPfNKlflSft9P
	 Jxv745ns5pYu8qnhDB3xzyWtmcPw0Cq/vsTVIZHIJ7RyoGVjGVVOwpC8Qjzk5ufFL5MPf
	 gqQNjoesN/oZxnCKSDNg+p0ZK5Dph/rbfIDkk+dLKYVqHattd1+IPtMKJUkRCtpE2W2e/
	 tYWKHs7YNMvsjp6AetGjDiQPR7Kn5KZqkDwGLNpoDwowJ96lIWCG19/ZazbDVYCtVLhHz
	 Oxtiktj+sk9hwg3uiHRmqlYJ0Cqku2wvbkN0+ka5zp8rKpAiWdEZ08cCOk7AKe7VSmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GaWhvexHkYkigdawBeshjM6P3zRURO3tUG4+Np22i8U=;
	b=hGw5fs7HRkur0NJtRH7jN1pmmvysMaVst2yRkDkUd0vXi4tXYwjzh4EmZVgBeJKE6kU3
	 IxaDN2gXrf6IFkLJS63612UBecS3Mbmn3wAfXUeU0LBM0983HwnJd+0+n3kEYJ9OaKDrH
	 6nK+GKilbtXAEBRPZYpn4J5uj9LuXgeoJviCtcYJXbKRxIlLTxBqy07cJk31PnBg0d/kz
	 ZURyeKBD50ZIh9L2FWqF+6iRY98Hm8652Fv/Mj9v+3YAPo7RFlX66U8PaPJFR8HyBjIXV
	 1sawF5HN+H0z5TqhGhBK7XEvNHW07kdblvLVSFlIOT/kUkZoomVEWveigM3QCxxQLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKxpvbee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE02606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 10:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKxpvbee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A41A71F00936;
	Wed,  9 Dec 2026 10:21:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811707;
	bh=GaWhvexHkYkigdawBeshjM6P3zRURO3tUG4+Np22i8U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LKxpvbee4oDZF9l5mgh3Z7fa5dwg1rIXMPMhGGg+ZIdgAfzFm+OuV646pp2l44q3Y
	 qzLIjUnjzi94GruuuVXAtABrjZsgIfLfQzNZw/medMjt5jq8LjUeezbMXlx3TdzG7D
	 Czgd+pKvY/xq9ulSS7dRe4J4r1nq1+h5so0xiIN10LqVWZwwshizZ74X90WpnPzVzq
	 JIaKe5WYxKtMPoegictYFr1dWxkvY5Fp7woFrnFjLfL0g5FNxpCiTTXcQjgLvwRJCi
	 TdMF4KlMbUNgIY4cC9Qe2+x0ymvfER8DiidBmrEjVMHMCfMosDKXrhYLqt42loIh7G
	 B52z8SRxwZKTA==
Message-ID: <sashiko-outbox-258498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v9 2/2] selftests/bpf: add MPTCP subflow test
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kalpan Jani" <kalpan.jani@mpiricsoftware.com>, mptcp@lists.linux.dev
In-Reply-To: <20261209100009.1798191-3-kalpan.jani@mpiricsoftware.com>
References: <20261209100009.1798191-1-kalpan.jani@mpiricsoftware.com>
 <20261209100009.1798191-3-kalpan.jani@mpiricsoftware.com>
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
Date: Wed, 09 Dec 2026 10:21:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] selftests/bpf: missing Signed-off-by trailer in commit message
--

commit 2c1fcd9fca2e62efa61645d2e12854ee0ea93cf3
Author: Kalpan Jani <kalpan.jani@mpiricsoftware.com>

> selftests/bpf: add MPTCP subflow test support
>
> Add declarations for the MPTCP subflow iterator kfuncs to the BPF
> selftest header.
>
> Update the burst scheduler test to track the best active and backup
> subflows independently. Prefer an active subflow when available and
> select the best backup subflow only when no active subflow exists.

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by
Documentation/process/submitting-patches.rst before it can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209100009.1798=
191-1-kalpan.jani@mpiricsoftware.com?part=3D2
