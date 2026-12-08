Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722414;
	b=Spa62w0s/XHQ/sNCZ/HhdxEDviBkOocQamVbc+PBKOQi05cMGVI2vwHhwnwCkDRtrv+m
	 LNHyuXlunsnqAIQxdZYSlHmGzflDC9OghAZk8AwYi4cvxR/qv1QzxwmwUotdDmpOmiZhW
	 GK9FPy9Q5I54XpkejftnCzdiuX3VgZ/Vb4DimAxBhvMvcHWfiy8zLFSUsc5tBkZ2sIApp
	 jKisA/8EfJiZhmCTgE5ABh0bN0Fs+VuzT6BpLlIMirvxhjlwJw2n7e2dx8E3R3bRBcnpe
	 JhsV/5IkwgP+jtBpzqwyh9cv15H5pzYdYx5IpDEalmQwyaGe5GgqSxgortDvXH3LVNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3UqmbLM4F5p44YLEjmBQE/MFC49PfKRIIxP6huc3M1g=;
	b=Zn15cPLwRTTfoMWX7iWNOWJGSslJHDJjEYUskCVJe+KbgasSk8wO34JRDlcp9fgqtiGj
	 3rS5gfVIFRQHaBwqlUkMlC7D3mHZ1pMv/QmZM3xmuehdnQYWvw+CQQFLtvb9M6qaYV9sY
	 meFvkTwzdHGDfixW2m+iij8lFXYWKUynQWjrECxkhLyQiyHclpiSPdHAAnx7txnCxjxGt
	 o/uCCsygJOYdGECcHP4xyfiEcvJGaeSsvoRBN15Mz9gkoilAgaeNg6y85rayixhtSNN8e
	 f6xcVZDJ+8ARei59GTeMsPQEOVVMMIEw7mxEuWtqL5Qt4FnnXqFibindfgao4VI9G+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfcCXYSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AB7606A32D
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfcCXYSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7679E1F00A06;
	Tue,  8 Dec 2026 09:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722413;
	bh=3UqmbLM4F5p44YLEjmBQE/MFC49PfKRIIxP6huc3M1g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nfcCXYSF03GKtXFe4O1zV6S/1rwVN3NQuwmgdbQv+72DeNut10PYtLf0XPM/xoIHP
	 mVG641g2xCOEZIVMxJ4g9LB5zrU7Vh99a/NuGR23lvrw7hJ+8aVgEzQ/XrzxkcRnoR
	 XsDsfOrM215Jt+OaJ/RVe5jt+6HUAU6Vdg+SJlvAdQzIVJGhfNzxCqP+9HmpOquhvZ
	 zLDNhYwkPxSzfCn+zl6VpL1GqRnNVGefG0hCI/Byht3w2PXKsJRbrnl1yyA0XZ0VN7
	 5pElBbQJYX+YuAQ5MReeupqFjdZE1dW861ZtwYXBI51d0m7l0nYooWsbtrYq+BwLDP
	 I15RWOPzYGZhg==
Message-ID: <sashiko-outbox-256093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next 2/4] mptcp: count the DATA_FIN in
 mptcp_inq_hint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <ac86030198523fb42bf05ce1983593dcd881e382.1796720923.git.tanggeliang@kylinos.cn>
References: <cover.1796720923.git.tanggeliang@kylinos.cn>
 <ac86030198523fb42bf05ce1983593dcd881e382.1796720923.git.tanggeliang@kylinos.cn>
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
Date: Tue, 08 Dec 2026 09:33:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: race between mptcp_poll() and mptcp_check_data_fin()
  on EOF handoff
--

commit 68102fda04522e52365ced61af9e8e1905544369
Author: Geliang Tang <geliang@kernel.org>

mptcp: count the DATA_FIN in mptcp_inq_hint

This commit counts a received DATA_FIN in mptcp_inq_hint() via SOCK_DONE or
a new mptcp_pending_eof() helper.  It also treats a pending EOF as readable
in mptcp_stream_is_readable() and as an exit condition in mptcp_recvmsg()
and mptcp_splice_read().

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index f41944dfd8d57..83920fbcf69c9 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -3712,6 +3721,8 @@ static bool mptcp_stream_is_readable(struct sock *s=
k)
>  {
>  	if (mptcp_epollin_ready(sk))
>  		return true;
> +	if (mptcp_pending_eof(sk, NULL))
> +		return true;
>  	return sk_is_readable(sk);
>  }

[Severity: Medium]
Can lockless mptcp_poll() race with mptcp_check_data_fin() and miss both
RCV_SHUTDOWN and mptcp_pending_eof()?

CPU0                              CPU1
mptcp_poll()
  READ_ONCE(sk->sk_shutdown) /* 0 */
                                  mptcp_check_data_fin()
                                    WRITE_ONCE(msk->ack_seq, ...)
                                    WRITE_ONCE(msk->rcv_data_fin, 0)
                                    sk->sk_shutdown |=3D RCV_SHUTDOWN
                                    sock_set_flag(sk, SOCK_DONE)
  mptcp_stream_is_readable()
    mptcp_pending_eof()  <-- returns false

With an empty receive queue, a non-blocking poll() right after recvmsg()
reported TCP_CM_INQ =3D=3D 1 can return 0 instead of EPOLLIN | EPOLLRDNORM.

Even if mptcp_poll() checked mptcp_pending_eof() first,
mptcp_check_data_fin() advances msk->ack_seq and clears msk->rcv_data_fin
before setting RCV_SHUTDOWN and SOCK_DONE, with no separating write barrier.

On fallback, mptcp_close_ssk() also runs __mptcp_subflow_disconnect() ->
tcp_disconnect(msk->first, 0) after mptcp_check_data_fin(), clearing
SOCK_DONE on msk->first so mptcp_check_fin_eof() can return false while
mptcp_poll() still uses the stale sk_shutdown =3D=3D 0.

Setting RCV_SHUTDOWN and SOCK_DONE followed by smp_wmb() before clearing
msk->rcv_data_fin and advancing msk->ack_seq in mptcp_check_data_fin(),
paired with checking mptcp_pending_eof() before reading sk->sk_shutdown (or
re-checking RCV_SHUTDOWN after smp_rmb()), would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796720923.gi=
t.tanggeliang@kylinos.cn?part=3D2
