Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547036;
	b=y2+WtZZLmE8oIhcVA7KghFk91Yc3Hb52uNut7b42WGxuRiV/ML+bWSY3nBYtaCxhBh/B
	 TQrB/HdGtvvzokqSD9LP+8h+yHkmOs/cC54qr2pbWvT3wGz7yu2CudxUFqBJby0/P6/SX
	 FTQAJWEyphDgcKono/Io84cjJ+ioN6k0ZxAa/EfOKmNA1zcGA6ObgDr0ThGCErrRGthcJ
	 0KH1yWyn+iL3Y5yPSKEiNmwoQiHNnu9HPj16zoE6W8tKgl8RrVFsNJDlso4ZeF8OzxhHT
	 iX8QL4EjNpS/toi9qRvC5IgITf6RRYzuCK4j1YlX9986np732lpdcu+HkVP88xZCCyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LT8l+Ue4O6eZrPaxDlyNgocjwBvhiw8K2sib4WTVLBU=;
	b=NHc9nyjZW+OmWb805Ay4ubqJ7Xu7oOYWewOqL7i7gRxjcWow/KkO7MTZGuFsz3agtkII
	 u/o+HCdV4p4YwO21dyUuuLjyoNPdPOPR6I/vSIzdNc+SoxPI/PezIYE6zI7yfl7uOQsJ6
	 /D43eYDmdutJPlAMsdwt5cSz9tLbFZBJ9OxjjEs9DyGhGfAfYjj8j9JvZFK0gXzRZyCVZ
	 EP+1OxS/BwaJcLAsR7rC4+txwMvnuNx2VO5Eh7gSmXXRTvTztx96MWBypocuYLMkbWWxT
	 Uhygs8QXAGLLwKIBc7FiTsp9106ttTo8f09KRmiSlli6yHcnT8BIZrbk3Y21ghajhTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZpU+03E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59CE606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZpU+03E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 308E61F000D9;
	Tue, 29 Dec 2026 12:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547036;
	bh=LT8l+Ue4O6eZrPaxDlyNgocjwBvhiw8K2sib4WTVLBU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JZpU+03E17AgR2+t5aGOmHZOyNIJOmFW+19it0EvFKAWXlAjWHi9TdSZFhHBosLI7
	 1flTineKgQmVYM4rSaJtmz5SPbuoYS1EfrgrMkur99eUzWo7A2JAEdxGeYYrilQTxZ
	 t7cFRJrCAQyCSvTGmredbrcGRjBqAftHENMEL8LWsBJRVhKZ8GHNHWK8VxQrLkEGmH
	 U2yHS+goQX5s331v+mEI0n0nFA9QFtiDQy4tq8v7GIoxzayjqbVfDWMfOrlkFu2kU5
	 QFS/D2hXxj9db2CImd0yjTa1YLkS+NxJw+8kit15SZcm6gWAapsRWuIgtz8OkNxVDS
	 bSY5+xIrxpaoA==
Message-ID: <sashiko-outbox-291510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v10 12/19] mptcp: pm: count
 re-announced addr only once
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-12-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
 <20261229-mptcp-pm-userspace-id0-case-v10-12-446ff86ebfbd@kernel.org>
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
Date: Tue, 29 Dec 2026 12:23:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: u8 wraparound of add_addr_signaled in
  mptcp_pm_announced_alloc()
--

commit efc9060b8163fd733ba624fea6ddc59e4b709589
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: count re-announced addr only once

This commit moves the increment of msk->pm.add_addr_signaled into
mptcp_pm_announced_alloc() so that re-announcing an already announced
address with the userspace path manager does not increment the counter
more than once.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index b5ed5b21f2e29..813bf9ffd349e 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -451,6 +451,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
>  		return false;
> =20
>  	list_add(&add_entry->list, &msk->pm.anno_list);
> +	msk->pm.add_addr_signaled++;
> =20
>  	add_entry->addr =3D *addr;
>  	add_entry->sock =3D msk;

[Severity: Low]
Can msk->pm.add_addr_signaled wrap around from 255 to 0 here?

msk->pm.add_addr_signaled is a u8, and after commit "mptcp: pm: userspace:
allow announcing ID0 addr" a userspace PM socket can announce ID 0 alongside
IDs 1..255 for 256 concurrent entries on anno_list.

On the 256th distinct address, the counter wraps to 0 so
mptcp_diag_fill_info() reports mptcpi_add_addr_signal as 0, and removing one
address then underflows it back to 255.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mptcp-pm-u=
serspace-id0-case-v10-0-446ff86ebfbd@kernel.org?part=3D12
