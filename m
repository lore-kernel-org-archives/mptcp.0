Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111789;
	b=SjLD3EynrkEM/2fseU3KMI+NqMo8NvEFfYMqUSKSMDiDRtKV8FAZ+k/OJZmgnnc294W0
	 0H2pfd3CYxFxRk9cY3ltIDSP7dQto4mUXQ5ZI1kglvUn9lGStbW/xUm615lWCVqn5h2Tn
	 W8pw0K0punAh01mzlUCkcuFkTVbaOoSFZQuHWOEUSTnH7QwPg5dR0axFUgaKtxuT+usMy
	 CW1n6fX4Y89k9sfhHGpNkg/UT8xS3C16BnB1bUyfLU40FpXU1ju6MGdo5LAEM838TIm1U
	 6ce6ISJmQPy1ajFyYy88wG7u4c3VzvtT30cy9geCOcFjry7hvqR84ikPhwsp5DLxTZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jzrppbjaS92hu1HtaCU7P6/kaqiYgz/szFkI0mtKoE0=;
	b=knCJNjU0gKHwTuhwr2RbpS1ldsB7vOHrJkHE3lKgse3wQsI44FvurfOQDlE41EDogxsm
	 hNo4a2i+NWoOVUCkI5AloyWRAdiXFOeCaM14s6+eF7VvO4AX1fUTtsS5/pke3lPUta1l0
	 n0LT5R4R8rFIppjP/ler0S+fZNPwykpJr061rkldZ52MNTQVaEG1vRxe2ZXhI7WZCiTvE
	 USQN3tgOWYfhGEbMdnLCONq39By/Tpm9XqknC0wY+CUPnSVWOCmrphUiZKWWBzVuD0jHu
	 y86jrgPa8BV1np8wZA+Y01y9hxx2tpX7+f7VHXrbByS5WdB3Lm48CmSea2qVyo3fzsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fprgMjpq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BB4606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fprgMjpq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF341F000D9;
	Thu, 24 Dec 2026 11:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111789;
	bh=jzrppbjaS92hu1HtaCU7P6/kaqiYgz/szFkI0mtKoE0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fprgMjpqSnGAA5A2Je8LXib3DlExqtN0kgdGb8oXbuQFNMKljm13zNT0XAtCWrhD2
	 jt4aoStVJzwBUcjZsOVHKCcvMPS+CjIUwanxp9QfzXn2KTKlP0QcY/jr6Z38wZ2/Wm
	 SXDfXsEFY0uxTpfmNbQS5AvvlCfL7Yzi5w/SccPHFw17X6akxY2Dxu6onBl9ERu/Ew
	 wfLH7lmbbtWv0tSFPlOYfbvDREgXDIOH240ArpcZjpDNhKUB8lCfKiPlUg4hV5lN4k
	 Ddpso6HkJeZiyWao8MCxrf68DLNpvzhglWdczp7fw7SdZUu6Fj71n+TEBi+oLyZgQV
	 fJxBGCiYcT/hQ==
Message-ID: <sashiko-outbox-287245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v9 15/19] selftests: mptcp:
 pm_nl_ctl: report dump errors
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-15-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-15-b2d3d2611e5b@kernel.org>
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
Date: Thu, 24 Dec 2026 11:29:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: single recv() in do_nl_req() misses
  multi-packet NLMSG_DONE
--

commit c83a0527df8e432a9596bd19bd266be01aa89e27
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

selftests: mptcp: pm_nl_ctl: report dump errors

This commit updates pm_nl_ctl to inspect the error code in NLMSG_DONE
messages from do_nl_req() and to exit with status 1 on syntax errors.

> diff --git a/tools/testing/selftests/net/mptcp/pm_nl_ctl.c b/tools/testin=
g/selftests/net/mptcp/pm_nl_ctl.c
> index 36a6d39b31bbf..823b17a1b56c2 100644
> --- a/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
> +++ b/tools/testing/selftests/net/mptcp/pm_nl_ctl.c

[ ... ]

> @@ -239,8 +239,16 @@ static int do_nl_req(int fd, struct nlmsghdr *nh, in=
t len, int max)
>  	rem =3D ret;
>  	/* Beware: the NLMSG_NEXT macro updates the 'rem' argument */
>  	for (; NLMSG_OK(nh, rem); nh =3D NLMSG_NEXT(nh, rem)) {
> -		if (nh->nlmsg_type =3D=3D NLMSG_DONE)
> +		if (nh->nlmsg_type =3D=3D NLMSG_DONE) {
> +			int dump_err =3D *(int *)NLMSG_DATA(nh);
> +
> +			if (dump_err) {
> +				fprintf(stderr, "netlink dump error %d (%s)\n",
> +					dump_err, strerror(-dump_err));
> +				err =3D 1;
> +			}
>  			break;
> +		}
> =20
>  		if (nh->nlmsg_type =3D=3D NLMSG_ERROR && nl_error(nh))
>  			err =3D 1;

[Severity: Low]
Can this NLMSG_DONE check miss dump errors whenever the first skb returns
at least one address?

do_nl_req() only calls recv() once.  When cb->dump() writes an address and
returns a positive length, netlink_dump() sends that data skb without
NLMSG_DONE and defers further dump callbacks and netlink_dump_done() to
later recv() calls.

As a result, errors on follow-up iterations (such as the socket closing
between skbs in mptcp_userspace_pm_dump_addr()) are missed with exit status
0, and multi-packet dumps are truncated.  Looping recv() until NLMSG_DONE
for NLM_F_MULTI replies would cover those cases as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D15
