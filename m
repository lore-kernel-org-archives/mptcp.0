Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104672;
	b=YgSBU6oty4E7Z/nwDyd3kjppASy21ocYQJRDZZI1rP/7OwEO5Y6zxPCfHDao0CHADVdh
	 LaH6Rxo5VJwnlbFem+rrNeNKg+YhyyyCW5hJRREnb9gq2mxAZ0rC8HQfWXLd3wUlERcd9
	 Mm6BV+wJWXEOLwas6F//1Yk8VPPyV5XkidfHNdP4d3g21m2PZu7RzyIeE5uYqoJKHTldn
	 8Ql85RNLZ91PDUVkl5vHXBua4oxPd1wYSonpnz2hfIlCmDJ0cF/wVD7/ic5Y3hsGM6Y7Y
	 0l3Vm1u4Q2lsMxVVylqjgPUcVcZ0/oQSsVnUVnZpjVXHuUM9ZKiVltL3KC+WY05p/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104672;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NCRMAtqB79jpb8+ZAUZ5wupf2WioDEuysBB0etXKCYE=;
	b=kk/W50IMiin1mE9Vt20QFrtBCaafq9Xubh0ZIQf7wxuNIlU9/BNxluhRIfSA9BNbYHaN
	 FzuhJDeQLLJQrIhsqUUepMCRkfrAE+PmI0Ucp1YpptWYMXPcBzO9nozyS6wsXnCDLoGAw
	 YMPbIDjhmKIM4EupUhOU+vd8vGKNtrS8hBPRxSbnlTZxjvEk/PTeztZ9l+4Ozqclj22AL
	 eCk/1WUaTXEBhuJSir3jGrGZ/Z/WWHtXLUGUs1m/TM4SxJeBMFxvwTJqn14gWuLV/iPBJ
	 YOFVcIWLmZW10mlTN2nfsSwkFtaioiNHCG2EJEiAlNINICvqklw+nyzmmop+IR4M0eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvVn0wkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD6C606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvVn0wkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC57B1F000D9;
	Thu, 24 Dec 2026 09:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104672;
	bh=NCRMAtqB79jpb8+ZAUZ5wupf2WioDEuysBB0etXKCYE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EvVn0wkH+7r/Z98yhBlnlgWAiRbTGyMgoeOwKq3JTl/7khl7yVwZidUgisTc473oo
	 avbQmM4Vq8TBDhW0d89x7a5Yeu/pGBjTWa5v9Ep2TD7vStJzNmo/6ZLgFcDM682+Ny
	 VlLs04Y4ZqfAKyEWU2hkuI6fruHssCRFZJ3YyuEXfNuxla+RMK+WTo3V48+cdrkJVA
	 Dm8XXXKopU6yF0adog4rUP68ajFsqwyGacMu4DtXL8GAOa9+04mkAug3A27Mtid6OD
	 XbbH/+Rs0BMlHFTqTbCIpPjOhidhSaLWrbCwIj7p7JoqEwoi7u14RBRHvJYablA5GL
	 F1UAjjlX0KzDA==
Subject: Re: [PATCH mptcp-net v8 04/16] selftests: mptcp: join: new ID0
 subflow from the right IP
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:11 +0000
Message-ID: <179810467148.3131.4781701278305472222@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-4-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-4-4fe2ae8655ec@kernel.org>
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

- [Low] In userspace_tests()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh:4226), the subtest…
- [Low] In userspace_tests()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh:4219), the new check…

--

selftests: mptcp: join: new ID0 subflow from the right IP

This commit changes the "userspace pm create id 0 subflow" subtest to create
the ID0 subflow from the initial IP address, 10.0.1.2. It also adds a check
that the same request from 10.0.3.2 is rejected, and it now expects an empty
address dump because the initial ID0 address is no longer dumped.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 8ba3b00bf1e4c..04011c6ae9888 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -4214,10 +4214,16 @@ userspace_tests()
>  		wait_event ns2 MPTCP_LIB_EVENT_ESTABLISHED 1
>  		chk_mptcp_info subflows 0 subflows 0
>  		chk_subflows_total 1 1
> -		userspace_pm_add_sf $ns2 10.0.3.2 0
> +		# from an IP not linked to ID0: failure expected, no new MPJ
> +		print_check "id 0 subflow from another IP"
> +		if userspace_pm_add_sf $ns2 10.0.3.2 0 2>/dev/null; then
> +			fail_test "unexpected success"
> +		else
> +			print_ok
> +		fi

[Severity: Low]
Can this new check in userspace_tests() (mptcp_join.sh) pass for a failure
unrelated to the ID0 address check?

Any non-zero status from userspace_pm_add_sf() is accepted as the expected
rejection, and the reason is hidden by the redirection to /dev/null.

userspace_pm_add_sf() returns the exit status of pm_nl_ctl csf, and
do_nl_req() in pm_nl_ctl.c exits with status 1 for transport failures too:

	ret = send(fd, data, len, 0);
	if (ret != len)
		error(1, errno, "send netlink: %uB != %uB\n", ret, len);

	ret = recv(fd, data, max, 0);
	if (ret < 0)
		error(1, errno, "recv netlink: %uB\n", ret);

The status is the same for any Netlink error, including an invalid token, or
a bind or connect error in __mptcp_subflow_connect().

In these cases, the check would pass even if the request did not fail on the
address and ID comparison in mptcp_userspace_pm_append_new_local_addr().

A persistent common failure should still be caught by chk_join_nr and
chk_subflows_total below, but a failure specific to this first request would
not be noticed.

Would it make sense to look for the expected Netlink error (-22, Invalid
argument) in stderr? That would rule out transport failures and connect
errors with another errno, but not an invalid token, which also returns
-EINVAL.

> +		userspace_pm_add_sf $ns2 10.0.1.2 0
>  		wait_event ns2 MPTCP_LIB_EVENT_SUB_ESTABLISHED 1
> -		userspace_pm_chk_dump_addr "${ns2}" \
> -			"id 0 flags subflow 10.0.3.2" "id 0 subflow"
> +		userspace_pm_chk_dump_addr "${ns2}" "" "id 0 subflow"

[Severity: Low]
With an empty expected output, how can this check in userspace_tests()
(mptcp_join.sh) tell a successful empty dump from a failed one?

mptcp_lib_check_output() only compares the exit status and stdout, and there
seem to be two ways for a failed dump to give an empty stdout with status 0.

First, mptcp_userspace_pm_dump_addr() can return -EINVAL, when there is no
matching msk or when the userspace PM is not selected. netlink_dump_done()
then stores this errno in the NLMSG_DONE payload, but do_nl_req() in
pm_nl_ctl.c stops there without reading it:

	if (nh->nlmsg_type == NLMSG_DONE)
		break;

print_addrs() does the same, and dump_addrs() then returns 0.

Second, the token extracted by userspace_pm_dump() could be empty:

	ip netns exec $1 ./pm_nl_ctl dump token $tk

The unquoted $tk then disappears, and dump_addrs() calls syntax(), which only
writes to stderr before calling exit(0).

The previous expectation, "id 0 flags subflow 10.0.3.2", would have failed in
both cases. The behaviour of pm_nl_ctl predates this patch, but this check
now relies on it. The neighbouring checks should still catch the known causes,
so the impact looks limited.

Could do_nl_req() check the errno carried by NLMSG_DONE, and syntax() exit
with an error, so that the empty expectation is reliable?

>  		chk_join_nr 1 1 1
>  		chk_mptcp_info subflows 1 subflows 1
>  		chk_subflows_total 2 2

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
