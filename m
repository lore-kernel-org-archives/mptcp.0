Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555452;
	b=fKacMer+Is3gc2ftBTevGR+xFqsvE+GbPPvKIphPTgd1vDGGvXPN/cHm488vpAslw45R
	 l9YrDZdNxWY2UHnKNT++PVoLgmuXvP+l1LuE4IniQm2Dn73bZLfiCsbRc/ElMUuYFli2u
	 oc94NHRWyuusHcoUusi7uPu3eF/Eb4Qti6o+cwy1yIy+1IyI+22kpI043YIaQnb2Un8ff
	 lzxSvQKmnagWMBfdbyfzCo6HxKAV94MWR+Vji+hSUBQUSR9QxrQ9UWuxM88Q5otp2MJ4i
	 DOxPAaQtO8aLG4+v8AsaPUparTJWJxv2bubRPfVy+w+IdsCVKO/igiBmxvIuS1QgzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555452;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IPM5IuYa3rZOLt0gEq1qUEccr+dxv6KX2CCYrrPRZZE=;
	b=etDJV+u9Ry3fL8MFnj4q4t87KonUtCdNJa3+wKp0gzHmvXgGeQYQiGdppN0RLVXi4DRY
	 tIWD9WqS9FHeWMaKsJtvuEL759IPbipcjEXS4w0qPNMX6aCrVJWXCxq3YxrU6m6wrZGuL
	 g9bsVp1QS2apNoPzuV7TMDa49teHcGSrhFs0FmB6h1Un/EoSJAWEnQr4IY/J0CplF4e7m
	 XAzHROZW8vPcAME3fcTAjCnunojGZQF/caY2IxMwXN4cC8yU8pCYM8ixbWlz6tC3d0EGa
	 1Axgtk6Qk+BCqgJQSCawwCCsfazsE1RujFtTnUz4MHSvykv1FNElrtHiaH5OZ3cIdxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnaQhZ0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C54D606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 00:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnaQhZ0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD351F008B5;
	Fri, 18 Dec 2026 00:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555452;
	bh=IPM5IuYa3rZOLt0gEq1qUEccr+dxv6KX2CCYrrPRZZE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PnaQhZ0rA8KNsYMtuAKhJZrO1XQXm7oQuSe3G0XL6l7V3euPP6AQZlxFNxvjbxH0V
	 GphOMoXoVxaeDCHlBVBiTsWZeyEUuWtJYEHsVACcaPKQjIhoosqLgQE+uSp87wW/98
	 VRNxnRjCtD2BJ/5ZXHi4LLLFU7DwcXxE4Aa+VTbYAbu57qHkNjlNIZ3NkggQV7UUh8
	 6a+oaI9p+89vZPtsm0gXMFh20Yxu9YK3JJoBDeBWEvWYKdkdw7P1aSXzUfiIMA3ZHo
	 t03vKnfZ3RfWjgzlj2baLhyohSJ4CTQzxT0VWMpiLQ+39fUkg2BBJlTz0h10zSVLgl
	 xRI8KkpJuzqFg==
Subject: Re: [PATCH mptcp-next mptcp-net v5 12/12] selftests: mptcp:
 userspace: send RM_ADDR between server and client
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 00:57:31 +0000
Message-ID: <179755545143.3145.6148146755306491254@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-12-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-12-df1a58dd66f9@kernel.org>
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

- [Low] The subject, the body and the new comments say an RM_ADDR goes
  out on the wire for each new `pm_nl_ctl rem id 23` call.

--

selftests: mptcp: userspace: send RM_ADDR between server and client

This commit adds pm_nl_ctl rem id 23 calls after each subflow subtest in
test_subflows() and test_subflows_v4_v6_mix(). The goal is to clear the
userspace PM local address entries, which are no longer removed when a
subflow is deleted.

> diff --git a/tools/testing/selftests/net/mptcp/userspace_pm.sh b/tools/testing/selftests/net/mptcp/userspace_pm.sh
> index 30a809752d1bb..4b4b3d5283fa2 100755
> --- a/tools/testing/selftests/net/mptcp/userspace_pm.sh
> +++ b/tools/testing/selftests/net/mptcp/userspace_pm.sh
> @@ -603,6 +603,8 @@ test_subflows()
>  	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$AF_INET" "10.0.2.1"\
>  			      "10.0.2.2" "$client4_port" "23" "$client_addr_id" "ns1" "ns2"
>  
> +	# RM_ADDR from server to client machine
> +	ip netns exec "$ns1" ./pm_nl_ctl rem id 23 token "$server4_token"

[Severity: Low]
Is an RM_ADDR actually sent here?

The subject says "send RM_ADDR between server and client". The body says
"explicitly send RM_ADDR after each subflow subtest". Each new call has one
of these comments:

  "# RM_ADDR from server to client machine"
  "# RM_ADDR from client to server machine"
  "# RM_ADDR6 from client to server machine"

In mptcp_userspace_pm_remove_addr_entry() in net/mptcp/pm_userspace.c, the
peer only gets a signal if the entry is still announced or is still the
source address of a subflow:

	/* only delete if either announced or matching a subflow */
	if (mptcp_pm_announced_remove(msk, &entry->addr))
		anno_nr++;
	else if (!mptcp_pm_has_subflow_saddr(msk, &entry->addr))
		return;

Every ID 23 entry here was created with csf ... lid 23 and was never
announced with ann. Its only subflow was already closed by dsf.
mptcp_close_ssk()->__mptcp_close_ssk() removes that subflow from the
conn_list synchronously:

	list_del(&subflow->node);

The 10.0.2.x and dead:beef:2::x addresses announced in test_announce() were
already withdrawn in test_remove(). The initial subflows use 10.0.1.x and
dead:beef:1::x.

So wouldn't each added rem id 23 call take the early return above? It
would free the local entry but send no RM_ADDR, and the peer would see no
REMOVED event.

The previous commit in this series, "selftests: mptcp: join: explicitly
remove userspace pm addresses", says the same thing: "No RM_ADDR is sent
for an address that is no longer used, and not announced".

The body's description "remove the local ID 23 on the server side, and the
corresponding address IDs on the client side" also seems loose. In the
later subtests, the added client-side calls remove ID 23. The
server_addr_id removals there were already present before this patch.

The same applies to the other added calls in test_subflows() and
test_subflows_v4_v6_mix(). Could the subject, body and comments say that
these calls only clear the local userspace PM address entries?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9%40kernel.org
