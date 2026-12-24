Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130905;
	b=Eua9LiJBl8vefz5LKIDCU0V9b76kXYiUfwlwVT6XTd9fwAnHAyf0HcxSs/bwfMkCqXI5
	 wTrJu/SQt2aD+l328Ow7PrmDpPkX/T3GfA66uJtO/HlJawDPAW8ThUgr4Jh4rozuRoBMV
	 DyyyTqQ7t/aLrGI9GflvdjQnP3oaFmTBbkhBd8ZPHQEPSLyQCnZja3j8ObCCOdsvDDkdl
	 twrK9oE98lafhmKaDdNzXLFOTvH+VVMG/192VxurfeaYzid6vBVxo58JfPb1hgBmoQMhR
	 62BSU/f/aEEZ3LYJSsbWy+NfFXSxHMO3kXMniLfX9N9cMz4To6BVzySeZijq63KWs+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TaZLhH3xYDDUveGwkEBUP+c0iIg7XroyBpinfb60YIw=;
	b=bv92hKLRv8mVzVqKzCgJCjL136q13JjXBvyezyELkGeaFmoc7LIgMEHgMvRLkRk5a2Jv
	 8TDgHsPUO2jCahz+Xe9ybYx6Jw0GQk1wJwqfJMQAlysc33naY97VjHeh+O7yq79saYD/t
	 OlnYR+uhU0bXX0jA98mPr/uGYA4/+g3E+OMeMEBvEqKYjmsdqv3yTMaZ/U+lWo20ZGqpj
	 XN+zlVoU9oLtXnxX3h6S46O1TkXIKdhFbowyJRN6PCnr1ebEknMH2Z3SGdG51sewBnESh
	 wHZ4PEUxSmTYUJSdm/JwQY2baQtgdynb+infdfM3+Mk4GZS3uAxdOiP9IEockbe6kpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dC4hMWWb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15420606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 16:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dC4hMWWb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 833CE1F000DA;
	Thu, 24 Dec 2026 16:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130904;
	bh=TaZLhH3xYDDUveGwkEBUP+c0iIg7XroyBpinfb60YIw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dC4hMWWb42yXNPmEkMHwMZxFyMOuiSY9uORWMVRc6xWPbK8Xm+Blk6lYHiK0ssDfn
	 pbZUNIPjmf/hemD4kYjGun+IcYT/ahlWcVnNN6bx/3JRD9pNa8xeIQ2Ngxd8cooqgA
	 Ze0oin2I1/zDWQpZOKcSFoo/E0mxn1Lb8p9IOk10bVxOmgQUEv49UisRmgYG5GSZSW
	 B4Lqk5GNRF+20EH2qCWFagavt3JOlXEUZ+N4W/5+HpBzkNcLalGcCwoS8ON+r2Bdg7
	 Bq6pzzPjtjKU9t8GnI53vXlWgTPuQ00xvmoMgmonjij2M+tFwg2HdD1Jw9oNUQyT+S
	 C1xprZdqkgzIA==
Message-ID: <sashiko-outbox-287526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6 1/4] mptcp: take token lookup references with
 acquire ordering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <2122295973@qq.com>, mptcp@lists.linux.dev
In-Reply-To: <tencent_B18CF480B2D00B79FB536280A75524DB2F07@qq.com>
References: <20261223164811.81548-1-2122295973@qq.com>
 <tencent_B18CF480B2D00B79FB536280A75524DB2F07@qq.com>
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
Date: Thu, 24 Dec 2026 16:48:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: Fixes trailers detached from final trailer block in
  commit message
--

commit 8f3524484cb8062620f38baf5ae6cdd2fb2546ef
Author: Hang Nan <2122295973@qq.com>

> mptcp: take token lookup references with acquire ordering
>
> mptcp_token_get_sock() and mptcp_token_iter_next() take a reference on a
> socket found on an RCU-protected hash chain and then re-read state to
> decide whether that socket is the one they were looking for.  The
> re-validation is only meaningful if it is ordered after the reference
> acquisition.
>
> The sockets come from mptcp_prot.slab, which is SLAB_TYPESAFE_BY_RCU, so
> the memory a reader still points at can be freed and reallocated as a new
> mptcp socket while the reader is between the chain walk and the
> increment.  The new owner publishes itself in sk_clone() and
> sock_init_data_uid() with
>
>         smp_wmb();
>         refcount_set(&sk->sk_refcnt, ...);
>
> and sets the rest of the socket up only afterwards.  A reader whose
> increment does not carry acquire ordering can have the re-read of
> msk->token and sock_net(sk) satisfied before the increment, that is
> against the old object's contents, while the increment itself succeeds on
> the new one.
>
> refcount_inc_not_zero() has not provided that ordering since
> commit fb041bb7c0a9 ("locking/refcount: Consolidate implementations of
> refcount_t"), which removed the ordering the previous atomic_add_unless()
> based implementation gave; refcount.h names this exact case as the reason
> the acquire variants exist.
>
> commit 5b5d8f351dd9 ("net: restore refcount ordering for lockless socket
> access") restored the ordering for the IPv4/IPv6 established lookups,
> inet_twsk_purge() and bpf_sk_assign().  These two mptcp sites have the
> same shape and are converted as well.  There is no behaviour change on
> strongly ordered CPUs.
>
> Fixes: 2c5ebd001d4f ("mptcp: refactor token container")
> Fixes: 96d890daad05 ("mptcp: add msk interations helper")
> refcount_inc_not_zero_acquire() was added by commit 7f8ceea0c580
> ("refcount: provide ops for cases when object's memory can be reused"),
> so stable branches that do not have it cannot take this change.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Hang Nan <2122295973@qq.com>

[Severity: Low]
Should the note about commit 7f8ceea0c580 ("refcount: provide ops for
cases when object's memory can be reused") be moved above the Fixes:
tags?

Git trailer parsers only recognize trailers in the final contiguous
paragraph, so the interleaved prose and blank line detach both Fixes:
lines from the Cc: and Signed-off-by: block.  That breaks git trailer
parsing, netdev CI checks, and stable backport tracking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_B18CF480B2D=
00B79FB536280A75524DB2F07@qq.com?part=3D1
