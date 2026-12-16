Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439698;
	b=nQGHkXzHoqj2mZOhxvSuz+UWoUWERRrOZJuYOBEbhV5QnXgFY95cN5GplMf01qjcblmQ
	 MRW9dTSBdD/LwdPmT+X+Ms59Dv8e0QJeu+p12cTYm4MMGGzNx93PX77K/MEOmyT8IqvAX
	 bNE6QIGmvKH8Wdk68PgN3MZd6HhQSmCJT23g6e4UQmSf4N4NfpiAdm99k/KyBoXdqtumY
	 gaDvcV4SwzIZeyFL1lSjtUV2uPxOP3Cu/32he3+BM27YIDBG6fonkkyaL83yE/6JBRoSU
	 w3cEFUFB8UrlHaVeYOVRLLY46OHPa0BhYdrlzgZUDcpnrom9XbVU1JhCPkD/KWGx0bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VJbo9qY/8ZRt4by0M8aSgbzFQREqGd4jx7I3GSpRl9E=;
	b=DwERcyJej29XLyQvqSREuNaMBCAUDcygvWMtbPI9UTn3Bb0jzxkJQKIanIBkExOwe2mH
	 n9Q6HIT5oy+LcslBkuth2hZiJRDuhBvIZWsTJ+Q4fCDVS8LWFNoNLammQHx0YVZY+TuXZ
	 jwbCvsSRa3YZctqtZ5EVtjJUN5BJisXvTmtGQuB1CtZk3cZDpWY/yZrNA/pvADGxu5R8u
	 dr3ZkA6DIHOyatf3WMcEzFyhhg/nMTUjt6f+ul57nhfO/ADMSUNtQsLLL/tMMF4EoD041
	 r2pdunJMhbT8ePUAfsK05topDvl1HuoMb3EE2ctm08dx2/YgTs+pUTrXhjofkn5R0pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C092DRNM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF3F606A31D
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 16:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C092DRNM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58BFF1F00936;
	Wed, 16 Dec 2026 16:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439698;
	bh=VJbo9qY/8ZRt4by0M8aSgbzFQREqGd4jx7I3GSpRl9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C092DRNMYlI5n5y7W9DCf8t2N3C3IIHiieszZa1w2WkGNOCNLVl1fPJ7yFOS21YkS
	 0USH99ibaXoqQVClLDhfgeW8QwA6eTgeJ9sB8eRACKiUMXJcoTUrqGVHVcnXsPNKSf
	 Rf8qTeYdRGMIaw3omIK3m5Bz7AdjLbwFKqnY67WaoGZlONAkLtYFk9hSgp5PDiIelB
	 ztIJbMYVh0eZcPuaimkcoTfuWhYOhnFJv6buc4MELOjkUI4f/3w0XCdkXx/xtX71Ig
	 yajTjklAQ/z7HkAnsjSBB/pEY3zAemuxRbrKcNeqhUTRz0qzKoCmgK5EOv76KiSCHK
	 O9w50L0yEtg6w==
Message-ID: <sashiko-outbox-273528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 8/9] mptcp: pm: kernel: count endpoint listeners as
 sockets in use
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-8-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
 <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-8-39063154cdfb@kernel.org>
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
Date: Wed, 16 Dec 2026 16:48:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: MPTCP_EVENT_LISTENER_CREATED sent before
  sock_prot_inuse_add()
--

commit df9e35164e065958089b5e02d8e847f1082db512
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: count endpoint listeners as sockets in use

This commit increments the protocol in-use socket counter when
mptcp_pm_nl_create_listen_socket() succeeds, and moves the socket back to
TCP_CLOSE if __inet_listen_sk() fails.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index d465524902f0d..725b2b073e355 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -915,7 +915,14 @@ static int mptcp_pm_nl_create_listen_socket(struct s=
ock *sk,
>  	if (!err)
>  		mptcp_event_pm_listener(ssk, MPTCP_EVENT_LISTENER_CREATED);
>  	release_sock(ssk);
> -	return err;
> +	if (err) {
> +		/* the subflow is back in TCP_CLOSE: like in mptcp_listen() */
> +		inet_sk_state_store(newsk, TCP_CLOSE);
> +		return err;
> +	}
> +
> +	sock_prot_inuse_add(sock_net(newsk), newsk->sk_prot, 1);
> +	return 0;
>  }

[Severity: Low]
Should sock_prot_inuse_add() be called before mptcp_event_pm_listener()?

A userspace monitor woken by MPTCP_EVENT_LISTENER_CREATED on another CPU
can read /proc/net/protocols before sock_prot_inuse_add() runs and
transiently see the un-incremented socket count.  Calling
sock_prot_inuse_add() before mptcp_event_pm_listener(), as mptcp_listen()
does, ensures the counter is updated before the event is delivered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-net-mptcp-=
misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org?part=3D8
