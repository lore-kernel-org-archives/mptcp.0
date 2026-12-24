Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104674;
	b=lOZ9GRA/4lT6/kAbEYJ8CmFFNp3t1zD4VuCWp7hek5Vm25dAaThKjrF2U5Uz9k3ZKghA
	 ofxEMOLA7s1RhGxti+fkvJKzWgKIVWrNjq0OD1jyTBiQNhToD2b8Wm4mppZthHJEOF5sE
	 Xz9jF/HC9tZpsEqNbD/UdANj59TFb6cAkt62hbwvNAVju5xmvORYLkoDwIielVZBEcuOC
	 ZnZe+41wVcfaALx93g4KcKS1soowJJ3vkNXbbU7ZdwcQPi+vOjrHROzH3d4lWEiJ9aNxI
	 JLjMawpFBE1FUguT1JoixXZPuT6JdOreoqDTwrwQc6pRvAKvGQ02yfJvughE631Amlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104674;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uPxWilfqZ6iBJHhJd+YBXxU1h/Ngj2YltnAOeSYxt9k=;
	b=JPkjn4y/EdmmJS3hHUspkG/h1P3URyp37nuGmgM4FFjKHDDeJfz5YnCNBFhiG9DlBZFR
	 r0Mca4GRKs6VSFPrfr3H95xkFmyq+UKmOGJ5ov5MuhwHQNV1qvAfRv4aR3XX/v71YZsi8
	 7nmPLFKhObusBM0P++x1TVKpEqtkMeI9pXjIdTQlr7mDMroLAt/iyNtC8cf5owTcYZoiN
	 oqS7HfKaFbv4Afkk5DYfftszHs2xAiPEqGWA6av4fMxiglD1ZkVzh/0k3XzrUkUEvuXjZ
	 XqaCgsKBCRq8BJ7+jV5fELBq3mA5vEakNLe7W+6OI7gYTiRIsmYvpw+B03FRnggMdog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/ysfzOq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E99606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/ysfzOq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 459411F000D9;
	Thu, 24 Dec 2026 09:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104674;
	bh=uPxWilfqZ6iBJHhJd+YBXxU1h/Ngj2YltnAOeSYxt9k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=W/ysfzOqSBCTH7wXLL5vR8wu+yiyguV8kenYsv012tmy63SZLiXB6p76xNREl6aAe
	 rpwWbER7ID95iN+lOmD4XRpNfwDozMVkxdu0Jx1Ddg7VVBCly0prrVT8BJt37uhxy2
	 N7E8gbrBvnOPvf2i/OgxO9wBpO1pLGcqjYIa1LSnY29wR93AH30ZunDj1eDHdHJv5H
	 5X29GCr4x2G5KsdAxvm8seEioB6f7d8uU16WOy4gp2UHcNRt7jMQ31vv24yu2Ibar+
	 bi8QkIbkVyEqZiReToOZ1OPkpN1Xv+o945llixa6nzNixKOtPZ/44YH2QXGBSjPtRh
	 8aLLqXNlpMwQQ==
Subject: Re: [PATCH mptcp-next mptcp-net v8 11/16] mptcp: pm: userspace: keep
 known addr on connect error
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:13 +0000
Message-ID: <179810467386.3131.16690835030786639699@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-11-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-11-4fe2ae8655ec@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, a failed MPTCP_PM_CMD_SUBFLOW_CREATE that has
  just added an ID0 entry does not roll it back.
- [Medium] In mptcp_pm_nl_subflow_create_doit()
  (net/mptcp/pm_userspace.c), is_new is set in one msk->pm.lock critical…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but a failed
  SUBFLOW_CREATE from an any-address local (0.0.0.0 or ::) with a non-…

--

mptcp: pm: userspace: keep known addr on connect error

This commit stops MPTCP_PM_CMD_SUBFLOW_CREATE from removing an already known
local address entry when the new subflow cannot be created. A new is_new
output argument reports whether mptcp_userspace_pm_append_new_local_addr()
added the entry, and the error path only deletes it in that case.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 220ad199caaef..605682b1a2236 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -177,7 +179,7 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
>  	if (skc->addr.port == msk_sport)
>  		skc->addr.port = 0;
>  
> -	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
> +	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL);

[Severity: Medium]
This is a pre-existing issue, but can a failed MPTCP_PM_CMD_SUBFLOW_CREATE
from an any-address local (0.0.0.0 or ::) with a non-zero ID leave an
implicit entry behind?

For such an address, __mptcp_subflow_connect() in net/mptcp/subflow.c defers
the local ID resolution:

	if (!local->addr.addr.s_addr)
		local_id = -1;

The ID is then resolved during the connect:

kernel_connect()
  tcp_connect()
    rebuild_header()
      subflow_chk_local_id()
        mptcp_pm_get_local_id()
          mptcp_pm_userspace_get_local_id()

If the routed source address is neither the msk address nor already listed,
this appends a second entry with the routed address and a new ID. As is_new
is NULL here, the create path is not told about it.

tcp_connect() can still fail after that, for example with -ENOBUFS from
tcp_stream_alloc_skb() or -ECONNREFUSED from tcp_transmit_skb(). The error
branch in mptcp_pm_nl_subflow_create_doit() then only removes the wildcard
entry from the request.

Would the routed entry, its ID and the local_addr_used increment then stay
until the connection ends, or until the daemon removes that ID?

>  }
>  
>  static bool mptcp_pm_userspace_get_priority(struct mptcp_sock *msk,

[ ... ]

> @@ -409,7 +413,8 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (!entry.addr.id)
>  		entry.addr.port = 0;
>  
> -	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
> +	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
> +						       &is_new);
>  	if (err < 0) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
>  				    "did not match address and id");
> @@ -427,9 +432,11 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
>  
> -		spin_lock_bh(&msk->pm.lock);
> -		mptcp_userspace_pm_delete_local_addr(msk, &entry);
> -		spin_unlock_bh(&msk->pm.lock);
> +		if (is_new) {
> +			spin_lock_bh(&msk->pm.lock);
> +			mptcp_userspace_pm_delete_local_addr(msk, &entry);
> +			spin_unlock_bh(&msk->pm.lock);
> +		}

[Severity: Medium]
Is a newly added ID0 entry really rolled back here at this commit?

mptcp_pm_nl_subflow_create_doit() forces the port to 0 for ID0, so the new
entry always satisfies is_init_id0(). mptcp_userspace_pm_delete_local_addr()
then returns before unlinking it:

	/* Linked to the initial subflow: only removed with RM_ADDR */
	if (is_init_id0(entry))
		return 0;

This can happen when ID0 has been removed with MPTCP_PM_CMD_REMOVE, and a
later MPTCP_PM_CMD_SUBFLOW_CREATE with ID0 fails to connect. The address
stays bound to ID0, and later requests matching only the address or only the
ID get -EINVAL until ID0 is explicitly removed.

It can also happen when the command is sent before the connection is fully
established. __mptcp_subflow_connect() returns -ENOTCONN, but only after the
entry has been appended. The leftover entry then makes
mptcp_pm_userspace_created() skip the real initial address:

	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
		goto out;

The notes below the '---' line mention that an ID0 entry is still kept after
an error for now. Both cases look resolved later in the series by "mptcp: pm:
userspace: keep addr on subflow destroy".

Could that ID0 change be ordered before this patch, or the limitation be
mentioned in the commit message?

[Severity: Medium]
Can this branch still delete an entry whose ID is used by another subflow?

is_new is set under msk->pm.lock in
mptcp_userspace_pm_append_new_local_addr(), but the lock is dropped before
__mptcp_subflow_connect(), and only taken again here for the deletion. The
new entry is visible to other pm.lock users in between:

CPU1
mptcp_pm_nl_subflow_create_doit()
  mptcp_userspace_pm_append_new_local_addr()
    adds the address with ID N, sets is_new

CPU2, MP_JOIN received for the same local address
subflow_token_join_request()
  mptcp_pm_get_local_id()
    mptcp_pm_userspace_get_local_id()
      finds the new entry, returns N
  N is stored in subflow_req->local_id

CPU1
  __mptcp_subflow_connect() fails
  is_new is still true, the entry with ID N is deleted

The MP_JOIN request path does not take the msk socket lock, so moving the
append under lock_sock() later in the series shortens this window but does
not seem to close it.

After that, MPTCP_PM_CMD_REMOVE for ID N would fail with -EINVAL and no
RM_ADDR could be sent, which is the symptom described in the commit message.

The commit message also says:

  "In this case, the entry still has to be removed: the other peer doesn't
  know this address ID"

Is that accurate when an MP_JOIN has picked up the ID in this window? The
race is acknowledged in the notes below the '---' line, but these are dropped
when the patch is applied.

Would it make sense to record under pm.lock that
mptcp_pm_userspace_get_local_id() handed out the ID, and check that before
deleting the entry?

>  	}
>  
>   create_err:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
