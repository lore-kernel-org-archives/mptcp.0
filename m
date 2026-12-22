Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953154;
	b=3lKcCQmTgQG/Wll0T8V9YS1CeW+laqhBmacoRjiSvzaqPB+w7iYKjrGNnsH0RbSVCM2U
	 t5jO4ke0LL+BnWmsuSzxDCo/Jgl/jsGDyzIKbI/utnDaZ4cm00X04SuMSTPmeOksXdn3d
	 k1aCJ936e0RmLwc39WV63zO8CG6T6xHrFNsuQJfeT6/Ja+a8j/Xi88KHLIoeq24Vozknv
	 oyFZGYm0FbBOVbMEyRDApXkJ92m7WygmMH+yaHx1XVo1MMDCpCWRGNX0/JhGgpuBABg1y
	 CoOWHeE4tUkvyJCdaEoXQ4fK3g9eYA2AEMOD25/i7yutRUmVk/smuPlT9U2B45yG74g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953154;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/+Mp6W4MQNeB0fdyzzfoa1+uUaJ/NuJ4dpGJhw72xAY=;
	b=GpbmkM93gJBgKX51MlRi6vuMZo9JIWN7BnrHaMxCjgRMD0r43HWRDgp+RGAQaI0G4At5
	 FNhE8xsqOIcP5fJ29ieDDt3KMzOxa4ccC0zG8Om8vGrB/xZeE3fzp0yF+WHG2FXEdCv51
	 2w7SdJR5AjwwzR9zM132CV4p+vYpAUBh8u6z1PRMli36K7Ai9oXTLDYu0XJBrhqXacmrx
	 n/QLbdL+scaQEVPbvv5qQ7r5fWgT9jJ3qqXgLU2bGQk8Wgyd6ezuHyqUYTBBDC1liO5MT
	 Y58bzsJlWZ1z9cxvASNiDzyRHPnbt3D8cenMN1BKBgfRz8bi79AK0ddfVkOBkKsjaBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyRdnDTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14E5606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyRdnDTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6437D1F000D9;
	Tue, 22 Dec 2026 15:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953153;
	bh=/+Mp6W4MQNeB0fdyzzfoa1+uUaJ/NuJ4dpGJhw72xAY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NyRdnDTqoVl74ucWM49sdlUmCBrc532Txcm9kWVwDA9jH90NePdAuWTtRM/j4ZNAb
	 /yXlZjyvLcsLkuzTDpWzxd77w6XG/uW9K/VUdf9nVdfwmEIMa5Etk1jfW9rXNK7TOe
	 K7mluS7NLLNc25Ak4UWn2yT4T32lLjv0REYxu8VRc3drXbRzvcKsrj2WRaI9ri+LgN
	 OOReR1erIRumiKEzd61V8aczP3OCPEJtkk4K8JjCTVSFEvLJxKIR7kInINWi8eW7LF
	 VV8ylwRkG5n1GOJnUmZPyQ9E5P1zvpAMWyg4oQ5FD6vDnr08nb0qWlEdtD7Bta3s/W
	 NRHSVfTNJW3lw==
Message-ID: <sashiko-outbox-284527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v8 06/16] mptcp: pm: userspace: no ID0
 exception for RM_ADDR
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-6-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
 <20261222-mptcp-pm-userspace-id0-case-v8-6-4fe2ae8655ec@kernel.org>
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
Date: Tue, 22 Dec 2026 15:25:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: mptcp_pm_has_subflow_saddr() misses or spuriously
  sends RM_ADDR(0)
- [Medium] mptcp: removing ID 0 can unlink a different announced ID from
  anno_list
--

commit e30fafee3e6df269f09a1111e1f099cbe60ae0e5
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit removes mptcp_userspace_pm_remove_id_zero_address() and the
special case for id_val =3D=3D 0 in mptcp_pm_nl_remove_doit(), routing ID 0
removal through the normal local address list lookup and
mptcp_userspace_pm_remove_addr_entry().

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index fd460e7385c42..b2f36daf16166 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -278,37 +278,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, s=
truct genl_info *info)
>  	return err;
>  }
> =20
> -static int mptcp_userspace_pm_remove_id_zero_address(struct mptcp_sock *=
msk)
> -{
> -	struct mptcp_rm_list list =3D { .nr =3D 0 };
> -	struct mptcp_subflow_context *subflow;
> -	struct sock *sk =3D (struct sock *)msk;
> -	bool has_id_0 =3D false;
> -	int err =3D -EINVAL;
> -
> -	lock_sock(sk);
> -	mptcp_for_each_subflow(msk, subflow) {
> -		if (READ_ONCE(subflow->local_id) =3D=3D 0) {
> -			has_id_0 =3D true;
> -			break;
> -		}
> -	}
> -	if (!has_id_0)
> -		goto remove_err;
> -
> -	list.ids[list.nr++] =3D 0;
> -
> -	spin_lock_bh(&msk->pm.lock);
> -	mptcp_pm_remove_addr(msk, &list);
> -	spin_unlock_bh(&msk->pm.lock);
> -
> -	err =3D 0;
> -
> -remove_err:
> -	release_sock(sk);
> -	return err;
> -}
> -
>  static void
>  mptcp_userspace_pm_remove_addr_entry(struct mptcp_sock *msk,
>  				     struct mptcp_pm_addr_entry *entry)

[Severity: Medium]
Can replacing the subflow->local_id =3D=3D 0 check with
mptcp_pm_has_subflow_saddr() cause RM_ADDR(0) to be missed or sent
spuriously?

If userspace removes ID 0 and then creates a subflow with id 0 and a
wildcard local address (0.0.0.0 or ::), the local address list stores the
wildcard while routing assigns the subflow a concrete IP and local_id 0.
A later MPTCP_PM_CMD_REMOVE for ID 0 fails to match in
mptcp_pm_has_subflow_saddr(), deletes the entry, and never sends
RM_ADDR(0), leaving the peer unaware.

In the opposite direction, mptcp_pm_has_subflow_saddr() does not skip
closed subflows or check subflow->local_id.  When msk->first closes while
another subflow stays open, __mptcp_close_ssk() leaves it on
msk->conn_list with its local IP intact (on graceful close, or on
disconnect when SOCK_BINDADDR_LOCK is set), so removing ID 0 still matches
it and sends a spurious RM_ADDR(0).

Likewise, because the ID 0 entry has port 0, mptcp_addresses_equal()
ignores the port and can match an unrelated non-ID0 subflow sharing the
initial IP on a specific port, also sending a spurious RM_ADDR(0).

> @@ -351,11 +320,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, str=
uct genl_info *info)
> =20
>  	sk =3D (struct sock *)msk;
> =20
> -	if (id_val =3D=3D 0) {
> -		err =3D mptcp_userspace_pm_remove_id_zero_address(msk);
> -		goto out;
> -	}
> -
>  	lock_sock(sk);
> =20
>  	spin_lock_bh(&msk->pm.lock);

[Severity: Medium]
Does routing ID 0 removal through mptcp_userspace_pm_remove_addr_entry()
allow removing ID 0 to unlink a different announced ID from
msk->pm.anno_list?

The socket token is registered before mptcp_pm_userspace_created() runs
(for example in mptcp_connect() before SYN-ACK arrives), and
mptcp_pm_nl_announce_doit() does not require mptcp_is_fully_established().
If userspace announces the initial IP with port 0 under a non-zero ID N
in that window, mptcp_pm_userspace_created() only checks for an existing
ID 0 entry and still inserts ID 0 with the same address.

When ID 0 is then removed, mptcp_pm_announced_remove() calls
mptcp_pm_announced_del_timer() with check_id =3D false, which matches
msk->pm.anno_list by IP and port only without checking addr->id.  That
unlinks ID N, stops its ADD_ADDR retransmission timer, decrements
msk->pm.add_addr_signaled, and sends RM_ADDR(0), so a later remove of
ID N misses anno_list and omits RM_ADDR(N) if no subflow uses that IP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-pm-u=
serspace-id0-case-v8-0-4fe2ae8655ec@kernel.org?part=3D6
