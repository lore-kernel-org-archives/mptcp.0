Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766743;
	b=NpZBvGXZ3gvljK+mP5QbQqJ+NgK8MTpeMiwmJSGYFzuIz0AOSaEMYxWBpxTTWql4AqwH
	 GlM2onACC3flnaml83uhxBSm/+kkcmdwltUI9taZV1lK9aibseDoIBTq6vgJD76R/YrgW
	 ZywSdmy/l6PhppLcj2odEZhyFGFD4f3hOP3QV7+RQo5Hx512eshEidaz8mJMTMgHT/7Gw
	 bJmz5zdrl5hqtMu847Jn0DkylZ/4dwJuVH+F6o2PJxSPFXnHy2EVFxmWXpxzg5Trm8LW7
	 OdSq+82vrbfsHRNDn5bH4RsQPp8O7pZLVCqRl5KzzhGND+ZapG885w3FiZmWswgINpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766743;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PzPhfjW0UU0Uy6E7X1vpkPVnKMtOq1T0jMTCTsCj+Xk=;
	b=cplpRwTudtBYEuM3JomfrCT+2mYJUabB9RDqJRZuvXSn/H3bdqdAIzddqTND/m6y0s+R
	 tYWQ+Uk+7Ncp9EOYXivEMmKZQz64TSMn6z5nGbw3ifoVUS6iKOkSwrV/0nF4WRq6G2Hec
	 D6Nanpd57a9LP6mhamZ1kudoeDKgTilIug0ACBsFSWaopJNceLS7qgzWQEOWVQ7Ye/AAE
	 uI1aIWE/IDB0ZnzKyXknQkNvQhZbcnSelWDdwnBQmscZFPBdazkoWPF2EbPZUWI/mQYhR
	 eiLQqmdu9CF905l7BXDpJ1io4S593sb/3oAMP1OTSHqQQf2kk4s8vn5xi3g3ny0CBEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsHytoaS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E05E606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsHytoaS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9B81F000E4;
	Sun, 20 Dec 2026 11:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766743;
	bh=PzPhfjW0UU0Uy6E7X1vpkPVnKMtOq1T0jMTCTsCj+Xk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZsHytoaSOy0LwZhKoXy82Ornc1TeKwMv3cG2FjW9DhsAMj3QL/GcxyFAjpwPnBxET
	 JQhr2tInwvH1EDsx5gOz/HF4AGQKFHapdmpoLpE7/mH5Sqb0OId0+zOPFdA2FdIzCw
	 fZUSVUuGMeCxk+4lSzO85Zvb0qLbVkG0V8xCr7WOEqeMYJU6fRMhnYKbASO6SY3yJP
	 y0zGW2GNZ1GSKO6ELGTUhzfKAk67BECKthgGLZV4IczIoXGt29j5Yk6+kL/cjyY931
	 G11X2zkTeSQ4/DbuatReVHPnhql41jYgQrgk7vLirH3Zt1nRpujWvuqe8Sd5pN/pBS
	 5v5Nbz9GdlR7w==
Subject: Re: [PATCH mptcp-next mptcp-net v6 08/15] selftests: mptcp: join: fix
 userspace_pm_rm_addr helper
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sun, 20 Dec 2026 11:39:02 +0000
Message-ID: <179776674263.3145.9193473117480746946@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-8-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-8-97023dab5c3e@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In tools/testing/selftests/net/mptcp/mptcp_join.sh,
  userspace_pm_rm_addr() now calls wait_rm_addr() on the peer, which is…

--

selftests: mptcp: join: fix userspace_pm_rm_addr helper

After sending an RM_ADDR, userspace_pm_rm_addr() waited for the RmAddr
counter to increase on the sender, but that counter is only incremented
on the receiver. So each call sat through the whole timeout. This patch
makes the helper read and wait on the peer's counter instead, as
do_transfer() already does.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 165265b628f7b..938a899858f61 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -3870,15 +3870,19 @@ userspace_pm_add_addr()

[ ... ]

>  	tk=$(mptcp_lib_evts_get_info token "$evts")
>  
> -	cnt=$(rm_addr_count ${1})
> +	cnt=$(rm_addr_count ${peer})
>  	ip netns exec $1 ./pm_nl_ctl rem token $tk id $2
> -	wait_rm_addr $1 "${cnt}"
> +	wait_rm_addr ${peer} "${cnt}"

[Severity: Low]
Waiting on the peer is the right fix. Could it make the later sender-side
checks racy, though?

Before this patch, wait_rm_addr() polled a counter that never changed.
It always ran the full loop, about one second:

wait_rm_addr() {
	...
	for _ in $(seq 10); do
		cnt=$(rm_addr_count ${ns})
		[ "$cnt" = "${old_cnt}" ] || break
		sleep 0.1
	done
}

Now it returns as soon as the peer's MPTcpExtRmAddr goes up. On the
receiver, mptcp_pm_rm_addr_or_subflow() in net/mptcp/pm.c bumps
MPTCP_MIB_RMADDR only after closing its own subflows. So the wait proves
that ns2 is done, but not ns1.

ns1 still has to receive the FIN and move its subflow to CLOSE_WAIT. Its
msk worker then has to run this chain before pm->extra_subflows is
decremented:

__mptcp_close_subflow()->mptcp_close_ssk()->mptcp_pm_subflow_check_next()

All of that runs asynchronously to the script.

In the "userspace pm add & remove address" test, ns1's state is read with
ss right after the call:

		userspace_pm_rm_addr $ns1 20
		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
		chk_rm_nr 1 1 invert
		chk_mptcp_info subflows 0 subflows 0
		chk_subflows_total 1 1

chk_mptcp_info() takes one sample with no retry and fails right away on a
mismatch.

The "userspace pm send RM_ADDR for ID 0" test follows the same pattern:

		userspace_pm_rm_addr $ns1 0
		...
		chk_mptcp_info subflows 1 subflows 1
		chk_subflows_total 1 1

Here ns1's subflows_total depends on its initial subflow leaving
ESTABLISHED after it gets ns2's FIN.

The margin before these checks has dropped from over a second to the
time it takes to spawn a few processes. On a loaded CI host, a debug or
KASAN kernel, or under emulation, ns1's FIN processing or worker could be
delayed past that window.

The notes below the commit message say this was considered, and no
failures were seen. A later patch in the series, "selftests: mptcp: join:
explicitly remove userspace pm addresses", adds another
"userspace_pm_rm_addr $ns1 10" call followed by a local_addr_used check,
also with no sender-side wait.

Would it be worth retrying in these checks, or waiting for the sender's
subflow to close, so they don't fail intermittently?

>  }
>  
>  # $1: ns ; $2: addr ; $3: id

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e%40kernel.org
