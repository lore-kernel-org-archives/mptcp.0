Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953096;
	b=tyWdmYcQI5vkp5t9Dl/bNNQj2TV7B0wZ2xlVvnQImN4bir9wuopDaKG4w/CZ1iash+Y8
	 TROnbS7TdkQddCkvjBNZislub8+7I7O7PT8SXc5w9tUX+GNiMGmL+/AptomKbrxeyxdmA
	 Hxqt2RgRwVCX0oQc5QtyzQuQgIhCFhYaGtXlGe+1UPXxuq59zxw0trxDgcVqO6rqY6XcG
	 HPfem3eQhM/z/hTYGVMcLKb7/bfNDfyy8XEKnm4RHzW/DuOyWCPRg2LmpGTYKFBcjzLkt
	 uqIibycN6RDg/m5jVZZ7Ynemtp7mU4RcVy8CtOWE1aYB6mGICkqMCAEtG2opN054dHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NrKe/LYcs8Fx5zUdwNT+tk78AGe5rtMODASdi6Dj6Jc=;
	b=xfr0AbHPXJa0hKAppB+9QAc4Q+l4TmYqNFAwyg5U3YgpjR4zM2UJBRwhkrNzXmp0Q8q0
	 uXDEHwxlr1AkS/c/+lnR/7Awk+GEdVGv9AsLoKDDIw5pToyW/glfuEBrdV0LDbkgYVht6
	 6QLhG1uGmR2O2kqNFklCdlDb1+csYv7Rfd+EZWEHmv2taFPBDUWEUDMyxkZkvpytDlSw7
	 Fdmhwc/VjBZ/yIv30A8pcJJ9tYPjc2sBjGlraQlfuIR7big++5SnflG1lhnfcIVzMs+a3
	 +9AyhpVdaK9nPrKU2w9hZBc5H5GilksgwywfbgPU+yAQP4JrbmpM1f3VbyWNwHbYjkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNyYEJqd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3577606A334
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNyYEJqd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33FC41F000D9;
	Tue, 22 Dec 2026 15:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953096;
	bh=NrKe/LYcs8Fx5zUdwNT+tk78AGe5rtMODASdi6Dj6Jc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fNyYEJqdTjN/WFMoVIktD0MbvXz1q8R6o357auDmAktBOCwwzLdFmySNgSK7rzOXq
	 trKdnVwKBHYhlH0pJm/5xv7MgR8iWQmm3Tj6VQkf8RbCX+lSoKUJvs6TAwPEp7QQYA
	 SOhbN81slCZtQpjU6TQ/5EyThAdyaMh5dXsxk6XF/3UscLbodVAsrGrcg5phwmztJH
	 4qec3lV9/dLDYySejtn0xAKj3ZjXVnBhR9TkOlH67BfxGSnemjY5+2O2JPcrjY0r07
	 j6dLbygl8wEKCeynsnabpxwoQsO0M199BDSonz6PSzG40D3GCDZWWHSagO7Vgn5Uqn
	 rVYcK6tHhju/A==
Message-ID: <sashiko-outbox-284523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v8 09/16] mptcp: pm: userspace:
 decrement local_addr_used when remove
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-9-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
 <20261222-mptcp-pm-userspace-id0-case-v8-9-4fe2ae8655ec@kernel.org>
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
Date: Tue, 22 Dec 2026 15:24:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: unguarded local_addr_used decrement in
  mptcp_pm_nl_remove_doit()
--

commit 4aa62d502f28700504434a479b055b24e11d8152
Author: Gang Yan <yangang@kylinos.cn>

mptcp: pm: userspace: decrement local_addr_used when remove

This commit decrements msk->pm.local_addr_used in mptcp_pm_nl_remove_doit()
when unlinking a non-initial-ID0 entry from userspace_pm_local_addr_list.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 073d59d822636..8581b4acac7ee 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -334,6 +334,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, stru=
ct genl_info *info)
>  	}
> =20
>  	list_del_rcu(&match->list);
> +	if (!is_init_id0(match))
> +		msk->pm.local_addr_used--;
>  	spin_unlock_bh(&msk->pm.lock);
> =20
>  	mptcp_userspace_pm_remove_addr_entry(msk, match);

[Severity: Medium]
Can this unguarded decrement underflow msk->pm.local_addr_used?

mptcp_userspace_pm_get_sock() checks mptcp_pm_is_userspace(msk) without
lock_sock(sk).  If mptcp_disconnect() switches the socket to kernel PM in
between, mptcp_pm_data_reset() clears MPTCP_PM_DESTROYING and a racing
announce can still populate userspace_pm_local_addr_list:

CPU0                      CPU1                      CPU2
mptcp_pm_nl_announce_doit()
  mptcp_userspace_pm_get_sock()
                          mptcp_pm_nl_remove_doit()
                            mptcp_userspace_pm_get_sock()
                                                    net.mptcp.pm_type =3D 0
                                                    mptcp_disconnect()
                                                      mptcp_pm_data_reset()
  lock_sock(sk)
  mptcp_userspace_pm_append_new_local_addr()
    list_add_tail_rcu(id=3D1)
    local_addr_used++
  release_sock(sk)
                                                    reconnect + flush addrs
                                                      local_addr_used =3D 0
                          lock_sock(sk)
                          list_del_rcu(id=3D1)
                          local_addr_used--  <-- underflows to 255

Because mptcp_pm_flush_addrs_and_subflows() zeroes local_addr_used without
clearing userspace_pm_local_addr_list, mptcp_pm_nl_remove_doit() wraps u8
local_addr_used from 0 to 255, corrupting mptcpi_local_addr_used and
preventing kernel PM subflow creation on that socket.

Re-checking mptcp_pm_is_userspace(msk) after lock_sock(sk), or guarding the
decrement against zero, would avoid the underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-pm-u=
serspace-id0-case-v8-0-4fe2ae8655ec@kernel.org?part=3D9
