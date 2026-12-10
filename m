Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905799;
	b=JW5doPOlCEbYiHPVDkYzPSW8cYHPmd0YtMjtXvUzYAp6F2AKjo1ksx8jclrDqXz3B02s
	 9gHcjNgkXuM8DtSeN8BcomTJ/fgsloQDXB/lwQzMCxOpO3yZ7NpKl+OavyZrz95SIm243
	 BcHLtk6q13+culO2p967IMYHajBbyXqFmlCmeF6cPuVAbcgMsrvwYQSnfVxO0Cc/+bke5
	 meAb54XcxfcvYsGvnvI5DnYzghA7yMPIZD1LASCanSvkWerhkCQ5kLal9NaBriAcRuOKC
	 o6vG/K8EJz8Jlc/PkyhJGwCju8+J1S3YLNbiOqD0CToOEdAKqJrSjYYNxFONfrJw7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=us/I85fR6xJDyg6iRAEt+DzvcNqbQnZBgyKNbYgQcto=;
	b=a/TqBUG6LqHMMMa3SVVsaGIhSe+HSgodJq7uSvVs9TDJEluk4IbOVHhJKKjUpGd8vtk4
	 8PnxfS193Xds8IU/5wSkgZk6pEmzv/5RUSqurJ7Em3YPk7aNJwV0DnjH2YgQUGGIP4Mi4
	 qpSeTpaMtsdYCmEoAEvO7icTDpN0sDJAf6tQOp7hyUs+sFsoIZvsbsCi7KzHvQh4vnddl
	 Zw3mba9PlqzWpaP/1q6BcH1AfxJKUt/KnnNjmUSknscdUPEoaK6o6muNeMoW78RBqypRv
	 wmbFwBC69zvZDXgHtKfy4OhB8PVZIzzJRraNEc0mRnrUbfkfYXjIhDnGXXkcLKuYmtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRNYoY78;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2771F606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 12:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRNYoY78
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E67681F00A11;
	Thu, 10 Dec 2026 12:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905799;
	bh=us/I85fR6xJDyg6iRAEt+DzvcNqbQnZBgyKNbYgQcto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BRNYoY78Ymqlssq2W3++LpcDoIRJoPACWqIGe2qJQhcNxfJf/DxDirfii9wkH3T/C
	 PwlLi/C+PtHXaZ2MJLujbl7oxkCKsHHUagleleaQ9hb+r4x19MedEprIPdSR9CAj/A
	 9oK8DEbX/lN5PGFCwKBDDlPGLlTBV92639yCRUha/Ohgn0f/4+wb0JB9ZgsLMni5K9
	 UpWp6rgcxVjpAlLGuEBHA/C1roQzd/LfFMENFusSjYeekaia5y81t1JwtpdF9DWhQ3
	 /i2HaaPJPqXa1hC+R26nDbwLXxeyC4jCUKUlrtF9uGuZwjZc+M4xK0VJts3pwIU0WK
	 c8ipuJH//CNwQ==
Message-ID: <sashiko-outbox-261037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 2/9] mptcp: reset the subflow on abort after
 fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-2-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
 <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-2-60e7d20d3bb6@kernel.org>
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
Date: Thu, 10 Dec 2026 12:29:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_do_fastclose() sends spurious RST+ACK in
  TCP_SYN_SENT
--

commit c08355459276e8aef2bc129e7158e7dd1233bbbc
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: reset the subflow on abort after fallback

This commit drops the fallback early return in mptcp_do_fastclose() so
fallback subflows also send a plain TCP reset on fastclose, and moves the
TCP_CLOSE transition in __mptcp_close_ssk() earlier so unaccepted sockets
are not reset a second time by inet_child_forget().

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index c866fcb72ad0f..5493f8ec7f317 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -3182,10 +3183,7 @@ static void mptcp_do_fastclose(struct sock *sk)
>  	mptcp_backlog_purge(sk);
>  	msk->fastclosing =3D 1;
> =20
> -	/* Explicitly send the fastclose reset as need */
> -	if (__mptcp_check_fallback(msk))
> -		return;
> -
> +	/* Explicitly send the fastclose reset, a plain one after a fallback */
>  	mptcp_for_each_subflow_safe(msk, subflow, tmp) {
>  		struct sock *ssk =3D mptcp_subflow_tcp_sock(subflow);

[Severity: Medium]
Should mptcp_do_fastclose() also skip TCPF_SYN_SENT now that fallback
subflows reach this loop?

An active MPTCP socket can enter fallback while its subflow is still in
TCP_SYN_SENT, for instance via mptcp_early_fallback() in mptcp_connect()
when mptcp_active_should_disable() is true (including with
TCP_FASTOPEN_CONNECT before any SYN is transmitted).

Before this patch, the __mptcp_check_fallback() early return let teardown
fall through to tcp_disconnect() or __tcp_close(), which both skip sending
a reset in TCP_SYN_SENT per tcp_need_reset().

Because mptcp_do_fastclose() only skips TCPF_LISTEN | TCPF_CLOSE, aborting
the socket (e.g. via close() with SO_LINGER=3D{1, 0}) now calls
tcp_send_active_reset() and emits an unsolicited RST+ACK with ack_seq 0.

Adding TCPF_SYN_SENT to the skip mask avoids the spurious reset for both
fallback and non-fallback sockets while letting __mptcp_close_ssk() close
the subflow.  The commit message also only mentions LAST_ACK and CLOSING
as states where a reset is sent unlike TCP, overlooking TCP_SYN_SENT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-net-mptcp-=
misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org?part=3D2
