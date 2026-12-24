Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111469;
	b=JWoTghoAoMo8LTJLxMrTIah5jext7RuJFkpCc2ZEtmeQbf9H7CliQA3gr5CWHDZrgRCd
	 FH9tq7xQkiephiNB1h9b0V8YaccT+DI8RPpKpNl4fNEf3OlXdqxLPhEucLL8G0yIw6SuW
	 GEEDvTkBM+iohcgnKjzbbzL8OvOE5+6a74iP6MXnWNxgVFgSdqxUyL6miSNxYo/d9bD3A
	 STE3EkYgXdnUcrtt0+UUfWwPC09NqEwJqkMgwNOxKXPcDQf23XUoGJY+l+ZXPGi1CWkL5
	 vuI9nWcyo+7Jm5OO3jKNRXKgti7qUIELWPr3CBaZjZnAsgHT7kOk0yDbqifw8pCFrCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cEK1NlsSgJThivx2rrv42SV2GHUrvcrRyAWwjgufl7g=;
	b=pujy6yUisUuKUacvRO4GsFHg2t0WfFq9/S6oW3XA+PwRSKy05ohEdDyul+qgwEkCGKi9
	 X0+hZTcdHGl6TVrV90Dvt6cbyTJ3WS3KagjggOMfRun6bNelBKNEAgcp8tdOwnGDWDGFA
	 pmKqqWPG/sUauxiSHXIH5enr/jPNMcKuc3Vj6kOqKIofxaRkD7ivNRGROtYdu1r7w5RJ8
	 VTLMrSrlrEuMB9UHg0eTQQbnwAsprFh6TtCvf1pijbBmqkWyYUKaZYvcZIwsaKGxLo63Z
	 fIX8uICW5UutEdi2L5Zo0MuUyWxzejtHtdlx1iWEAqnWx1OcRYa0ApPoKOfK25+HPNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laQMf1iN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DB4606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laQMf1iN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C530F1F000D9;
	Thu, 24 Dec 2026 11:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111468;
	bh=cEK1NlsSgJThivx2rrv42SV2GHUrvcrRyAWwjgufl7g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=laQMf1iN0gLMSil9Uji9GMFpkNKw3FI3XgHTIIDoJzF6nPANQ5TBqqew5gKHiywlx
	 92aiYBg/uCDnKPJETSYIS9FitVaKHjFiAWCN8KzKfrkBSOUUFyfmtNl8yu7AgW4hXA
	 CE9mIk9nLzNOL0uzRavfKQ5hFMJHZYRn9/Ekcz9xNy3cZsWUIxvRtuJAS/v1wvvBvK
	 rSnnBXjk4LdjaM8E9Ec6kSdSeK/DVYyLaw8/WvsmPAa3qamfH5pLf+WGBgU4tlbu3P
	 gv2bJsXlL1MUcKN9i5IqJZyJF9JO6Eb2UeEq3y3SEpHLMhuCNs1OFU7TllKVJEKLKt
	 nGxjBc9WWyZRg==
Message-ID: <sashiko-outbox-287235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v9 11/19] mptcp: pm: userspace:
 decrement local_addr_used when remove
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-11-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-11-b2d3d2611e5b@kernel.org>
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
Date: Thu, 24 Dec 2026 11:24:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: local_addr_used underflow via
  mptcp_nl_flush_addrs_list() TOCTOU
--

commit 60bf21c991d7991940e9c0c7779fddba6afcdb48
Author: Gang Yan <gang.yan@linux.dev>

mptcp: pm: userspace: decrement local_addr_used when remove

This commit decrements msk->pm.local_addr_used in mptcp_pm_nl_remove_doit()
when unlinking a non-ID0 entry from the userspace path manager local address
list.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 6e8332b9daf58..0073ab3fa3eab 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -365,6 +365,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, stru=
ct genl_info *info)
>  	}
> =20
>  	list_del_rcu(&match->list);
> +	if (!is_init_id0(match))
> +		msk->pm.local_addr_used--;

[Severity: Medium]
Can this unguarded decrement underflow msk->pm.local_addr_used from 0 to 25=
5?

In net/mptcp/pm_kernel.c, mptcp_nl_flush_addrs_list() checks
!mptcp_pm_is_userspace(msk) before lock_sock(sk) and never re-checks it.
If the socket switches to the userspace PM and records a local address
before the flush runs, local_addr_used is zeroed while the entry stays:

CPU0                              CPU1
mptcp_nl_flush_addrs_list()
  !mptcp_pm_is_userspace(msk)
                                  sysctl net.mptcp.pm_type =3D 1
                                  mptcp_disconnect()
                                    mptcp_pm_data_reset() /* userspace */
                                  connect()
                                  <softirq>
                                    subflow_token_join_request()
                                      mptcp_pm_userspace_get_local_id()
                                        local_addr_used =3D 1 (id =3D 1)
  lock_sock(sk)
  mptcp_pm_flush_addrs_and_subflows()
    local_addr_used =3D 0
  release_sock(sk)
                                  mptcp_pm_nl_remove_doit(id =3D 1)
                                    local_addr_used--  <-- wraps to 255

When userspace later removes that entry, the u8 counter wraps to 255 and
corrupts the per-socket mptcpi_local_addr_used count reported via MPTCP_INFO
and sockdiag.  Checking local_addr_used before decrementing, or re-checking
mptcp_pm_is_userspace() under lock_sock(sk), would prevent the wrap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D11
