Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360525;
	b=kuq1V8uSnIhS27q6ZKlG/Eb223EW0cbmZxSRi7DMfVOFCYFAEsgU77KB19ZIMxAsFu+J
	 A+qwEezSmOIFtfsBMxgFc3paw3Ut9pMaSVVUnQctnY395APYz5wmkYrAC0yZ8Fk7CSMdx
	 FIDJH40HeWy+2jsWzKqNjpSDZgwX53JWtSzJUvAu5N57mAA7aLrdCyV+s8fjWLKY3GNs/
	 eL19lOQyaDLF52VvGP0/JzjjzdC7OG9oQsnEtmPzeN2M76Sbmmbp50vkigq0CIqA9RjTN
	 ndEr7a0kJ5kxLcGWz7/BsEKN2M1hy76KFcatNMM2SgU6zPh9y+9jqvO7q7dUirhrDRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V7G2jLfiYLXvQvwBA9LIY92cLkCp58CMDuXYGcQsJrc=;
	b=pm82ziMu/K4lDCd0lo8w0EFUjozhjXHuq9gEkOjnSfaOtX8lNLpsu1DW4DIzzNhACrPo
	 G2NmKuBoSBiUDeI4tXY2kB0hlYHbPVL7rG3Bf/eGZdiw6fMdJJz7PwLhwhdgKPJ1AoMez
	 T+Ukksx4V+INiQxnm7LEYJVhi9KAGy8mgaarG/u5rPWpD/lSkFCvSB6gCExvGajFaDy4D
	 ozlD624Troe2iznO+XDjWCoGy7l/ZusAkSKuvavA1Rff7P+tbHsUJ7gOtZoBkgYsU2Gj7
	 9ykZzQVwIqjAUayn555X3oRhBwibg9NrrQE8rE23EGyqszjrSM2lPsEYzh8nc4c7Zag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VR0d9N72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76989606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VR0d9N72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3101F00936;
	Tue, 15 Dec 2026 18:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360525;
	bh=V7G2jLfiYLXvQvwBA9LIY92cLkCp58CMDuXYGcQsJrc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VR0d9N72RwkoIKwwsEVLOVcRgI/YhkauJb4bgg5igNH6tfzrw7qXKCSqpc4PBqZPw
	 1CwZWS4Y8GcPVhTuLO2w2Tub5WpUgwMyyBNLBOPXnwxDdk59ptrfeCHWmbKt1jKQJv
	 Tgl0xL6Z2o0LAli4jxCvPvscUYocLBLIa1pTDsFu2+9CFutxBatlDxVupbkXccdbOt
	 6LkcIbO0hi3UwIfrWsEFtXYMUzCLwluhO8ltyVmpCGyY30CxxRTVlzD+1dsKfE1QaF
	 bBTMC0sBFUUuvoII8I/VWUaVDrhcAge8WauSvaeOzHeDoRzbXNfl6/dG7S1s+7nBF+
	 IcirC0G/GxM5g==
Message-ID: <sashiko-outbox-271263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 04/13] mptcp: fastopen: keep listeners and
 connections
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-4-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
 <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-4-93da7d8d2e37@kernel.org>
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
Date: Tue, 15 Dec 2026 18:48:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: incomplete state guard in mptcp_sendmsg_fastopen()
  disconnect retry
--

commit 9baeb1aaa0303c349b269a1ae23bdd8bc9022214
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: fastopen: keep listeners and connections

Skip the deferred mptcp_disconnect() retry in mptcp_sendmsg_fastopen()
when the socket is in TCP_LISTEN or SS_CONNECTED, matching TCP behavior
for listeners and connected sockets.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 25d58e8a0e958..a98b0a4abc6fa 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1938,11 +1938,14 @@ static int mptcp_sendmsg_fastopen(struct sock *sk=
, struct msghdr *msg,
>  		 */
>  		if (ret && ret !=3D -EINPROGRESS && ret !=3D -ERESTARTSYS && ret !=3D =
-EINTR)
>  			*copied_syn =3D 0;
> -	} else if (ret && ret !=3D -EINPROGRESS) {
> +	} else if (ret && ret !=3D -EINPROGRESS && sk->sk_state !=3D TCP_LISTEN=
 &&
> +		   sk->sk_socket->state !=3D SS_CONNECTED) {
>  		/* The disconnect() op called by tcp_sendmsg_fastopen()/
>  		 * __inet_stream_connect() can fail, due to looking check,
>  		 * see mptcp_disconnect().
>  		 * Attempt it again outside the problematic scope.
> +		 * A listener or a connected socket is not disconnected there,
> +		 * as with TCP.
>  		 */
>  		if (!mptcp_disconnect(sk, 0)) {
>  			sk->sk_disconnects++;

[Severity: Medium]
Can this still call mptcp_disconnect() on error paths where
__inet_stream_connect() never attempted to disconnect?

For example, on a TCP_FASTOPEN_CONNECT socket in SS_CONNECTING
(TCP_SYN_SENT), an early error in tcp_sendmsg_fastopen() such as
-EOPNOTSUPP returns before __inet_stream_connect() runs, yet this branch
tears down the deferred connection and resets the socket to SS_UNCONNECTED.

Similarly, if inet_shutdown() moved a closed SS_CONNECTING socket to
SS_DISCONNECTING without purging sk->sk_receive_queue, a subsequent
MSG_FASTOPEN returns -EINVAL without disconnecting, and this branch
still calls mptcp_disconnect() and drops unread data.

Instead of filtering socket states here, could mptcp_disconnect() record
when it actually deferred a disconnect due to msk->fastopening, and gate
this retry on that flag?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-net-next-m=
ptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org?part=3D4
