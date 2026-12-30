Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657230;
	b=VhC5qWGYSMez4Sy7gtVz3uxeKgb/1z6NBUWcbj0bQ0yvccNFEJi/uNF6mJT5gDSWekBx
	 3nLKa11EOWgk1QRor3ToqHae5WH2J8X+Sl5kScF5cpuGVc4TTR/2isf5hgp8+QOKQsAqx
	 R3WfOrBsKg5DOxQgwd8kOcekK8Frhu9Htm6wuqmJVbZ2dhazWWon/G7IGP26vlliMl7gy
	 rK1AdEC0fMWlzUV4voMaWkWSHzf+kKxsI4EvU12KmDEmehGDaXRIpWwTNvaMJgEWok1DT
	 1xLeA6EJDq5cIbFBlknbkXwwoWsOpj5DIIDKcLp2pC+ZGVxyXg6gpH3mG88+pXriqAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=66Dso4ut8uxn4CmyeTgHjIVEBBCXfciAK+psgBK3LBc=;
	b=cEDOH6c+PtT+63B8tNIgTyv5aB8k4Twfp4YfFIrdgB9ay3AJ7OWytgvsM/2W+M33TUYo
	 oCuoPhgQmA5xzAN52YjzxaXvwmeOSZM51XaoWyXm5MdS6qo8/gg3elsQ39ePeVdfQJkv7
	 eB7tZllY/DWk2zar5Al2+0fWaxbK2O7GYtwreBEEnCDPlCtoTFOsLJ7M+OZOvo4stQPaL
	 2o/ttkfbED0KUthvU0aap+wOyLiUcn32UQYgnFjBfuLvTcVVqYS2P+/88N1YlVzLy5f/+
	 ZpzFJUTJ8Gt8ndocRaKoZif+OUtGhFJMDpWoBNB57ijxZyoebofgkIGjn2yGjsYznaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2Qr+6qt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4387D606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 19:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2Qr+6qt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8BC1F000DB;
	Wed, 30 Dec 2026 19:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657230;
	bh=66Dso4ut8uxn4CmyeTgHjIVEBBCXfciAK+psgBK3LBc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=V2Qr+6qtFeYkd17f2WonYZHBgD0rBqavAE8uvV9VSjPAFQGzvroxvHn7CEO/ehd/l
	 qZAVpsGKUtrsK8Q5XCxbkCx3DkDmDGWhSx1Ncdpsxy69r6qUAW/7jgV5nkkQN/vW4V
	 cUt9cL+Ksvcj+XYBdqB6354BrdmYKzCKrKxbzI8kQPergM8h1fw/XQtlpuNOlzUF0p
	 01hoGPIZdO5mWBcwXZznvmnONCYw+/CblBCsGkLTd3ExOWzeFUTFQynzubTybsL/Mq
	 OicrwSgn3ibnCFxxI4Z25W9O2eg5iRUrUjp2G9BUCKKlTsJ/EeBZn3hfCNBCXjcLBs
	 Gjs3tseIZoWow==
Message-ID: <sashiko-outbox-293229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v11 10/21] mptcp: check the port
 the MP_JOIN was sent to
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-10-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
 <20261230-mptcp-pm-userspace-id0-case-v11-10-22f201fcdea3@kernel.org>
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
Date: Wed, 30 Dec 2026 19:00:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: MP_JOIN to port 0 under TPROXY matches port-less
  ADD_ADDR entries
--

commit 408ba57c985d3ab4c44924742e037af5dd1ea9ee
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: check the port the MP_JOIN was sent to

This commit changes MP_JOIN port validation in subflow_check_req() and
subflow_syn_recv_sock() to inspect the request and child sockets instead of
the listening socket, so that the destination address and port of the
incoming packet are checked against announced addresses.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index aecc758a3373d..4a76a43991ed4 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -269,13 +269,13 @@ static int subflow_check_req(struct request_sock *r=
eq,
>  			return -EPERM;
>  		}
> =20
> -		if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
> +		if (subflow_use_different_sport(subflow_req->msk, req_to_sk(req))) {
>  			int local_id;
> =20
>  			pr_debug("syn inet_sport=3D%d %d\n",
> -				 ntohs(inet_sk(sk_listener)->inet_sport),
> +				 inet_rsk(req)->ir_num,
>  				 ntohs(inet_sk((struct sock *)subflow_req->msk)->inet_sport));
> -			local_id =3D mptcp_pm_announced_get_id(subflow_req->msk, sk_listener);
> +			local_id =3D mptcp_pm_announced_get_id(subflow_req->msk, req_to_sk(re=
q));
>  			if (local_id < 0) {
>  				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTSYNRX);
>  				subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);

[Severity: Medium]
Can an MP_JOIN to destination port 0 under TPROXY now match a port-less
ADD_ADDR entry in msk->pm.anno_list?

Port-less ADD_ADDR entries are stored in msk->pm.anno_list with
entry->addr.port =3D=3D 0 to indicate that no alternate port was announced.
Previously, mptcp_pm_announced_get_id() received sk_listener, whose bound
port is always non-zero, so saddr.port could never be 0.

With req_to_sk(req), ir_num comes from tcp_hdr(skb)->dest, which TPROXY
and tcp_conn_request() allow to be 0.  A peer sending an MP_JOIN SYN to
port 0 on an announced address gets saddr.port =3D=3D 0 in
mptcp_local_address(), matching the port-less entry in anno_list.

subflow_syn_recv_sock() repeats the same lookup on child (whose sk_num is
also 0), accepting the subflow on unannounced port 0 instead of rejecting
it with MPTCP_RST_EPROHIBIT.  Rejecting saddr.port =3D=3D 0 in
mptcp_pm_announced_get_id() would prevent this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-pm-u=
serspace-id0-case-v11-0-22f201fcdea3@kernel.org?part=3D10
