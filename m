Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858172;
	b=FsEtW8ZaJohsM/z3iAs5SJVSf0ZSf7XWsyH1gwfc6JCK8J/NYn/9ftHeOdhrjwdYdIHq
	 FxL3SjnLhsNEtYzMRTMByfveZJSVrYgsdNpYeH/YfKayQN8yKS47n/cL6uNRpYy0cPBSC
	 7tr1mJIJmCYkBbzXi8nvINjJrtFLE2fZkShmp2uUzOZGgRf2xl7+XRKKE+pmaSjy9uUeq
	 rQoWuTPtOUo+A20bMkXBWD6pp8WWxd/owKaNi0xQdzmRNqXkUOzstjCbVsFx9n1JcNlVG
	 Y3bXKxvA23U/NxmrjMIxwjMxbzKff0VinkN8oMAZ9Jz9+hOtpXFKLorCMRyAwSJUuXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858172;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aIhTw39LVIZO6rmaqUBvBImOV5+U4CFKz1Mr4emRDU0=;
	b=Qr44ZDU4SiIzBSBO4IJL8VYzzgeVNkvV5cGT7E3jWx4h5DXJXVslLafyXYwukeFTsK7J
	 Mt0ACv0kmF8k8V5hZtTz42c2LCzvJ5zdQ07zWqksgiCwVesZ5rq8TnxqKcuOv/QzSOM6/
	 bDtepLD1GANhvJEAvcVqJYxDypaFmb1FcgE0ViK62LKZVyi5KKTL4CNzQTslKEnBSkEjr
	 mbwXJ02jJq1WOMp94GkYHCG3m2hL8Dnkg+shfu3TL6Zqx9ji/6aRS552ptTrz/uP3QsG4
	 N/+HIrxMXwyY5d54mM3Wpa6FQsB2UGI0zlWtWC6X2FZGPUCuJDRzhHbK02J6WQxpnnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfBi0oIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8652606A329
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 23:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfBi0oIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CAB71F0092B;
	Wed,  9 Dec 2026 23:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858171;
	bh=aIhTw39LVIZO6rmaqUBvBImOV5+U4CFKz1Mr4emRDU0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IfBi0oIMNmpe5eMU6+z4TOsdVLf77IZ/sq2kVo9FI+NXnzTr7U/S/P9u76WLkPhTi
	 KYanvHMeMUw4ZGDQzZEkQavtg0YBKSztsQpOaO3jDm4PhBXZZFypAre+XroYZCF7rF
	 g29dKaczFaFafiXuRasFgf2w2DeWz4PfakM++EMoBceVDscOY07soAUz6nU4UeYfbq
	 s6x/cftDbuaTeAwtUbEKUoBr3czCQ0Ua989yCO3TJJkuTOaoq3TEacfZFycv+6Xzc/
	 QbihzoWJJuQYzjHG5hhcUAhb3/DqDNaDxxNYku9idCt2D71KJx1ndIbml6WsQ8+Jv1
	 VLLzKTD5YHDug==
Subject:
 Re: [PATCH mptcp-next 2/4] mptcp: count the DATA_FIN in mptcp_inq_hint
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 09 Dec 2026 23:16:11 +0000
Message-ID: <179685817114.3145.5280750299222745620@kernel.org>
In-Reply-To: <ac86030198523fb42bf05ce1983593dcd881e382.1796720923.git.tanggeliang@kylinos.cn>
References: <ac86030198523fb42bf05ce1983593dcd881e382.1796720923.git.tanggeliang@kylinos.cn>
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

- [Low] Discarded by baseline verification (false positive).
- [Low] mptcp_check_fin_eof() in net/mptcp/protocol.c loads msk->first
  twice with plain loads: `(msk->first && sock_flag(msk->first,…

--

mptcp: count the DATA_FIN in mptcp_inq_hint

The patch makes mptcp_inq_hint() add one byte for the DATA_FIN when
SOCK_DONE is set or a new mptcp_pending_eof() helper reports a pending
EOF. It also factors the fallback FIN check into mptcp_check_fin_eof().
A pending EOF is now an exit condition in mptcp_recvmsg() and
mptcp_splice_read(), and mptcp_stream_is_readable() returns true on it.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index f41944dfd8d57..83920fbcf69c9 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -588,6 +588,18 @@ static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
>  	return false;
>  }
>  
> +static bool mptcp_check_fin_eof(const struct mptcp_sock *msk)
> +{
> +	return !__mptcp_check_fallback(msk) ||
> +	       (msk->first && sock_flag(msk->first, SOCK_DONE));
                ^^^^

[Severity: Low]
Should this read msk->first with READ_ONCE()?

Before this patch the expression was only used by mptcp_check_data_fin(),
which runs under the msk socket lock. With this patch it can also be
reached without that lock:

mptcp_poll()
  mptcp_stream_is_readable()
    mptcp_pending_eof()
      mptcp_check_fin_eof()

mptcp_poll() only calls sock_poll_wait() and does not lock the socket.

The comment on struct mptcp_sock says the first subflow may be
dereferenced outside the socket lock only "using suitable ONCE
annotation". The writers follow that rule, for example in
__mptcp_close_ssk():

	if (ssk == msk->first)
		WRITE_ONCE(msk->first, NULL);

mptcp_poll() also uses READ_ONCE(msk->first) for the listener case.

Here msk->first is loaded twice with plain loads, so the compiler can
reload it between the NULL check and the sock_flag() dereference.
KCSAN may also report it as a data race. The helper next to it,
mptcp_pending_data_fin(), is marked "can be called with no lock
acquired" and uses READ_ONCE() or inet_sk_state_load() for every field
it reads.

The second operand is only evaluated for a socket that has fallen back
to TCP while a DATA_FIN is pending. As far as I can tell, msk->first is
not cleared on any path that poll can reach today. So this looks like
an annotation and KCSAN issue rather than a reachable NULL dereference.

Would something like this work instead?

	struct sock *ssk = READ_ONCE(msk->first);

	return !__mptcp_check_fallback(msk) ||
	       (ssk && sock_flag(ssk, SOCK_DONE));

mptcp_check_fin_eof() is still unchanged at the end of the series.

> +}
> +
> +static bool mptcp_pending_eof(const struct sock *sk, u64 *seq)
> +{
> +	return mptcp_pending_data_fin(sk, seq) &&
> +	       mptcp_check_fin_eof(mptcp_sk(sk));
> +}
> +

[ ... ]

> @@ -3712,6 +3721,8 @@ static bool mptcp_stream_is_readable(struct sock *sk)
>  {
>  	if (mptcp_epollin_ready(sk))
>  		return true;
> +	if (mptcp_pending_eof(sk, NULL))
> +		return true;
>  	return sk_is_readable(sk);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796720923.git.tanggeliang%40kylinos.cn
