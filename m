Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927639;
	b=uUmVFHRniLzbx7zRFvZwmzqrvPlFhKjv1dXlbHLV9IritDSwiSxJZpO4QrCxu8+0IjD+
	 t1YSNRv+lTrwBsnseUA0xc7TpB21HicLk1/+gpVTWcfbzol5fpHn+cGwgyVKP7UOw+Stm
	 oXJH9HkuZZlpLBUqX1n2eqtrYVOamqmlLnyqRMgiV4VmZTyFaaJdYdt5vAyzQaydEt2j3
	 CGy6rg16E0AaHOmueshNlRBTzuDtK78nYrQONs1nI9rxoIojHdunYCZKS5t2ZgKkv4fbv
	 5NNu37wPydoGyJMrFofZg2lAxdwrGfY7LxXD64x30src8Cx9cLw71Ii9irFQgcf/AlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927639;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=f1ZfkVB3rVbz5k6kHk9Ke8pb39TVpEa4Kdfu+gBKqY4=;
	b=bpzHH1hkus+pi4iA5iH7BaSfASmBLASAbhWfuFnJD7UEFslacNda9LTI+NUe8u8wCs7v
	 I4wUMKqiP0wezWvFSt5v79vL47ci6FlAcLzQldksuG3WuerEVOPtHWeA1BAXH5Or6f37N
	 xXMXMSJ/1p0XWAdjKeOSFpuoU+sMgPCmbimHQVjL6ulKfQUU63FPGQeVPWmmbCyT4FkVU
	 pHcJS2X0AnBC+gsDvLudgj2KldaL5fgkxpa9kKO/E2IcGX5RBi2uI/RqNRao5APLQF0rA
	 aMPNkgpapei/prc/pEhC+rBFmjMBuq4BkeYCJvNsWp9hv1jlQP4jdECuTi/4lBGCasQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BkJFU+V6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA575606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 08:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA575606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BkJFU+V6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797927637;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f1ZfkVB3rVbz5k6kHk9Ke8pb39TVpEa4Kdfu+gBKqY4=;
	b=BkJFU+V6NAkxTOXuZ096uJ03HQ4bpcaX5Uwu8XmZRbbypQ2nQraqiSSH2sphLP/S2REo2k
	Y17Hvsjiu2VfvBA75nnamP6Kzyz1FmHMQ3OLd8wDnrL9nW3sp/Ds6PfLJAfTe7yU3m0EpT
	jgab1l8fEU3SgVp+jL3M8u+Q94tGCQ8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-93-3vKK44FaPP-75iT-vEaLXg-1; Tue, 22 Dec 2026 08:20:36 +0000
X-MC-Unique: 3vKK44FaPP-75iT-vEaLXg-1
X-Mimecast-MFC-AGG-ID: 3vKK44FaPP-75iT-vEaLXg_1797927635
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4f1378d7ad7so25823f8f.2
        for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 00:20:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927635; x=1798532435;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1ZfkVB3rVbz5k6kHk9Ke8pb39TVpEa4Kdfu+gBKqY4=;
        b=qXR7CinmNFJRkjfBRfn7ydZ5b+p1tEY9jJZKRUC+QUwe35jt13YI+uqQCEY/JQvV+4
         jDRd/GBfTXHCUjQQjzkascn6wkjGru4R1Vj8nfYorZ3GCBuZv4zPtAx1XjljqdUNIntP
         ipQvQdUfU9X+UG/x/VLQl2h8X1mucJiSLqzE1qAXGCHCJOoKk9/DwUc/ulxOAgTHxmof
         JUoEoopkZlTypNmac11eHPBM+7WzeJSZb0CIGUh4sE+zKq8My66ic+rag0O7/obZe4qK
         np2AKw6d63RuBnedpyIsKgdCepGDRzsTp3h1EiamRvqsWbTxKegHWh4HeZ4uH0oMg9Cp
         wMKg==
X-Forwarded-Encrypted: i=1; AL+hErGgGTSiIqQwSZzUd+ft9/0OXSHKsT3Ewqy5K6nVQO5KlX08obph50oaaqGzIXet7Z8R9IH14w==@lists.linux.dev
X-Gm-Message-State: AB4q+uECUS54+WTxN/gMIMPoSHsIvmTqQHhlEPaC2vMPnIKaZv/kAtzn
	TxPKk0UbTv/ev1jiJYlAl86Qywa+pWBO3+S2zorBPC6XIPaAvM3LOrWFEf/UyfL3PVL2977TTof
	9ddMDufob2maNLH0flwQx0X5t16oFn86oS8qWiGItwSm1PfYKOtnVRJqT
X-Gm-Gg: AZFdTZdfmvJtnv+Dj0SfKrGUkHOYtltBmUL9weJGtgFy9oYPA8hpbHDbQkdrChNpwbE
	bxdhusLDjGGeQcY/ZgyvkDfWKb7gIkVfwgQPfwakU1VkhF+pIwCiTAcf0m5YPxFh2zoT2QECUIC
	THW2AvZ+NNpesbO5nV0DwPsST615a7wtDm+rH9tEcY0LhPNJe0afHC0W9BgL7v/eZqTjUPgmi/D
	5x7J4HeK0+EGO47pd/rBqVf0y3Gd1QlABssfTG/jGeqAAVwu/qw8ufXZilZNqED6reLcmX1u1nv
	NLrlUcrObTTVE+zDCjb5FvMt/yFhwRxNlUATPeLtT6iBJU9XsEhKmwQijK+OmuB6zNdpQGVHK0K
	nc0v8orqdusWvQJ+lx+Bcg3KeAEVlVK3AAJ1y8Vw5H7uromdPc8CmFzEM1Aj5pRCfTAtKtaJ277
	bMHF8TWco8MvxWs3u15fZz6wyXxPGpXWPUMFCVkfIwG5KUTPdzh8tXPRs=
X-Received: by 2002:a05:6000:184d:b0:4ef:fb02:713b with SMTP id ffacd0b85a97d-4effb7a23cemr2094957f8f.2.1797927634773;
        Tue, 22 Dec 2026 00:20:34 -0800 (PST)
X-Received: by 2002:a05:6000:184d:b0:4ef:fb02:713b with SMTP id ffacd0b85a97d-4effb7a23cemr2094905f8f.2.1797927634281;
        Tue, 22 Dec 2026 00:20:34 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm21249695f8f.30.2026.12.22.00.20.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:20:33 -0800 (PST)
Message-ID: <342ed668-783d-4697-bb35-50611a5a2648@redhat.com>
Date: Tue, 22 Dec 2026 09:20:32 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] mptcp: diag: fix use-after-free in subflow_get_info()
To: whipsee@icloud.com, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org
References: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vadHZJEriGI5eVCg__6nacK9hwX3KSbWN7UHag_ohQM_1797927635
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 20:51, whipsee@icloud.com wrote:
> tcp_diag_dump() collects the sockets of an ehash bucket under the bucket
> lock, takes a reference on each of them, drops the lock and fills the
> netlink reply afterwards. For a subflow, tcp_diag_get_aux() reads
> icsk_ulp_ops and then calls subflow_get_info().
> 
> subflow_get_info() takes the subflow socket lock first and enters the
> RCU read side only after that. If the subflow is closed in between,
> tcp_cleanup_ulp() runs subflow_ulp_release() under the socket lock. That
> queues the context for freeing, but leaves icsk_ulp_data pointing to it.
> tcp_cleanup_ulp() then clears only icsk_ulp_ops.
> 
> When the reader waited for the socket lock, or was delayed before it,
> the grace period can end before the reader calls rcu_read_lock(). The
> read side does not protect the context in that case, because the free
> was queued before it started. The reader loads the stale icsk_ulp_data
> and reads freed memory, which is then returned to user space in the
> netlink reply.
> 
> Check icsk_ulp_ops again once the lock is held and the RCU read side is
> entered. A cleared pointer means the ULP was already released, so report
> no subflow info, as is done when the context pointer is NULL.
> 
> The window is narrow. To reproduce it reliably, add mdelay(1) before
> lock_sock_fast() in subflow_get_info() and dump MPTCP subflows with
> sock_diag while short-lived MPTCP connections are created and closed.
> KASAN then reports, on a kernel with that delay (line numbers include
> the added delay):
> 
>   BUG: KASAN: slab-use-after-free in subflow_get_info (net/mptcp/diag.c:40)
>   Read of size 1 at addr ffff888003aa6864 by task poc/38
> 
>   Call Trace:
>    <TASK>
>    subflow_get_info (net/mptcp/diag.c:40)
>    tcp_diag_get_aux (net/ipv4/tcp_diag.c:103 net/ipv4/tcp_diag.c:138)
>    inet_sk_diag_fill (net/ipv4/inet_diag.c:333)
>    sk_diag_fill (net/ipv4/tcp_diag.c:284)
>    tcp_diag_dump (net/ipv4/tcp_diag.c:538)
>    __inet_diag_dump (net/ipv4/inet_diag.c:823)
>    netlink_dump (net/netlink/af_netlink.c:2366)
>    __netlink_dump_start (net/netlink/af_netlink.c:2481)
>    inet_diag_handler_cmd (net/ipv4/inet_diag.c:983)
>    netlink_rcv_skb (net/netlink/af_netlink.c:2591)
>    netlink_unicast (net/netlink/af_netlink.c:1342)
>    netlink_sendmsg (net/netlink/af_netlink.c:1927)
>    __sys_sendto (net/socket.c:816)
> 
>   Allocated by task 46:
>    subflow_create_ctx (net/mptcp/subflow.c:1938)
>    subflow_ulp_init (net/mptcp/subflow.c:2077)
>    tcp_set_ulp (net/ipv4/tcp_ulp.c:150)
>    mptcp_subflow_create_socket (net/mptcp/subflow.c:1899)
> 
>   Freed by task 12:
>    kvfree_rcu_cb (mm/slub.c:6897)
>    rcu_core (kernel/rcu/tree.c:2919)
>    handle_softirqs (kernel/softirq.c:669)
> 
>   Last potentially related work creation:
>    call_rcu (kernel/rcu/tree.c:3395)
>    mptcp_subflow_free_ctx (net/mptcp/protocol.h:819)
>    tcp_cleanup_ulp (net/ipv4/tcp_ulp.c:124)
>    tcp_v4_destroy_sock (net/ipv4/tcp_ipv4.c:2491)
>    inet_csk_destroy_sock (net/ipv4/inet_connection_sock.c:1305)
>    __tcp_close (net/ipv4/tcp.c:3319)
>    __mptcp_close_ssk (net/mptcp/protocol.c:2764)
> 
> Fixes: b8adb69a7d29 ("mptcp: fix lockless access in subflow ULP diag")
> Assisted-by: Claude:claude-sonnet-5-5
> Signed-off-by: Mihalis Haatainen <mihalis.haatainen@bountyy.fi>

You sent the same patch 3 times in a few mins, every time with a different
formal error. Please read carefully the process documentation, experiment
locally till you are sure to get it right, and wait at least 48h more
before re-submitting.

/P
