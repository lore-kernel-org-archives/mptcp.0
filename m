Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852309;
	b=aB8WoBkvKPjNDPmL1X3ye+l54Jfd9KrzsQJ6cO+jq0kq3AwEyrgDxbsNlV8tR/q7Ly3p
	 XRYSPHsU9j4SSXNzfP+lFMfxaIisTop9P5wj7X5sKptsenIVhLeE0NUaIpVuHqD2okwE/
	 cuwRv4zOzrBN9lqcjjgXDtr3EGqBm6dUaQWTxqCqqqDS7HK7MXxLmY4xokADdCYHIv1S8
	 7MkueMvYMepkEHXg9TlajtIWlfEoJft+t1zin5DPW5abiSeOUnm/nHWQCcwn0ZOe11I8o
	 xKkASns8D5a7+9dOwkxsxYQsLiiPNYRapp0/JTwXzLHY65oebJjI9UBZdB+whI5Vnqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0TySHkv0f3LaG50w4tWdmHO5dW0A1wMHrYE0xeawU60=;
	b=2VeI7Wy1Pbqf3qKSYfVevZxw+pDg3PXnlaaRMoXB4JEFhndOdkagODnPRmGJc+ntSUV6
	 /QJQbvI090AHuvyLqKTyohSM8HEPzrJHGU0+9wv7iTYBSwcQ+iJ1f7Fhh+EE32toL6n3J
	 nmO64ZdNbyNUStyxDKRWwof7NWUXgdoMwLVW3WRL4/SP7ulX96lwx7fgC2PBMZG8qmPfv
	 oxIznwelTU6jNghmxV0r9XH5OtW8f353eR7nsZa5byDgoLhjF2zmE/MlkiubJDCpTOFtg
	 mhD8tBhobLZQQB9YDsqOJY5GPjV4uuiH8GFAAbYX4ARmUSn9B+v2wGLis9t1Eb6b+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEqm9pR1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A6E606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEqm9pR1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AEF31F000D9;
	Mon, 21 Dec 2026 11:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797852309;
	bh=0TySHkv0f3LaG50w4tWdmHO5dW0A1wMHrYE0xeawU60=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SEqm9pR1VF9gsrRQDqPCDAOkI6weB5lI6eLHNJMbssOrccYIMYU8XG6ybmkPidB5n
	 rYLx9uitEiS/Fyag3/9HPIkmU3x9TWF4apSAJsoQUp2UQNAZxxYF6dUA0e5mO5M4Oy
	 4T9cGvRrh4BqyAsoN7+aetg+ocZmwKrcu32hFXPcAJ4fKdjgq/FcJi8UeZHiMKPYsW
	 XKhHRCXG3+srL3Z7UrpSBQ25N07Hwx1VnsDs1y2HzHsd41AOkM14ldI++9pQZ/vYCm
	 Ea/ShxK2huOoH5hYZxqtw3chtmutw+OAxHONUvcDA6irB3acP7+57HEry+ZMv9Znl2
	 Pomz+BBJQAPCQ==
Message-ID: <sashiko-outbox-281542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v7 07/15] mptcp: pm: userspace: allow
 announcing ID0 addr
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-7-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
 <20261221-mptcp-pm-userspace-id0-case-v7-7-afe925038cce@kernel.org>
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
Date: Mon, 21 Dec 2026 11:25:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_pm_nl_subflow_create_doit() zeroes port for
  non-zero-port ID0
--

commit 041892d0655548954013100f827336ac76d8b8e7
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: allow announcing ID0 addr

This commit removes the check rejecting address ID 0 in
mptcp_pm_nl_announce_doit(), allowing the userspace path manager to
announce an ID 0 address.

Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index b2f36daf16166..d7fe6b15fcf6f 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -241,12 +241,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, s=
truct genl_info *info)
>  	if (err < 0)
>  		goto announce_err;
> =20
> -	if (addr_val.addr.id =3D=3D 0) {
> -		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
> -		err =3D -EINVAL;
> -		goto announce_err;
> -	}
> -
>  	if (!(addr_val.flags & MPTCP_PM_ADDR_FLAG_SIGNAL)) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr flags");
>  		err =3D -EINVAL;

[Severity: Medium]
Can removing this check allow an ID 0 entry with a non-zero port into
userspace_pm_local_addr_list and break later subflow creation for ID 0?

If userspace removes ID 0 and then announces ID 0 with a non-zero port,
mptcp_userspace_pm_append_new_local_addr() stores that non-zero port.
However, mptcp_pm_nl_subflow_create_doit() still assumes ID 0 has no port:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
    ...
	/* The ID0 entry has no port: this one is only for the new subflow */
	if (!entry.addr.id)
		entry.addr.port =3D 0;

	err =3D mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
    ...
}

Because mptcp_userspace_pm_append_new_local_addr() compares ports, zeroing
entry.addr.port mismatches the stored port while matching ID 0.  Every
subsequent MPTCP_PM_CMD_SUBFLOW_CREATE for ID 0 then fails with -EINVAL,
even when userspace passes the exact address and port stored for ID 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-mptcp-pm-u=
serspace-id0-case-v7-0-afe925038cce@kernel.org?part=3D7
