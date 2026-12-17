Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476216;
	b=TF8tY9lArMLQ46qShPktiID59Ah0Er7SglhoZBCam8n1rj3iJwhHLowt7IU5kWNpGS/r
	 Pru1b1xBs9BaUF6O699P0oeHR9zvk7LZaIquY7Y0q5eidnXzibePXngPnmf5i4F+U1zna
	 5rbVJrVuUmdQWIhxC6u1RqVZvt/7a/kQHfcknJmtp2SUgWS0xGniec0NhOamjaROg4PWe
	 agrmcRfW7xQmtxaZNwH0auP1UFX+9MBZX+D7mignELl0pAXRcFm9HkBrZ7/fmyDTjdW7K
	 9AMF7mDzazAMQMw8/w74s80xLqwT1oqdPu0/sg0NsNasuje3U1QAxcYkE4Zq5Lh1TsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476216;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+tfxxlKziLAev9UxWShlC4/XEOTc/9CTLzsghl1lfvU=;
	b=tw7crq9VyU9G/X5NrcwmEolFFpAbeDDUyYR7aHYCwVixwT1BN3A/vRPdZERS3qPU8SHY
	 eYXE8pqHe+kJu/G9wi73bpgcLPIuZ6J0hM35NaoN4EzUkRzdBxYbVXKRvLXtDAg14sGp3
	 CbpcYr4IRuCcJPIdbtbbF3a5VdU/s0mXqsoS9goa1arlQoQeEfAlqItm5DHEanrwChA7n
	 vV6q48r6/vLTQsUcF4hHuDKHzwsoQ61y/eCyN+zMJic+Gf1EEeM43/gagCl0Q2Vxm3w95
	 4osFsHUzBLF7gCBMsy6TRLXZFczb1WgpVLilV0bW91UtnMgJq8Y4S/7ju9CKlAdqNqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RlSdfZBC;
	arc=none smtp.remote-ip=91.218.175.86
Received: from mta0.migadu.com (out-86.mta0.migadu.com [91.218.175.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB7B606A324
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 02:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB7B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RlSdfZBC
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=zwD6fYKoKaARO962aWW3GW5oOgT5e/EtxtmK/7fSTiY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797476213; v=1; x=1798081013;
 b=RlSdfZBC4LqhMykibGbaGOzJYfLC3QN22RAWfzJVqfIWJYTD5BjcRTfVIRBK2JPimdUomzq0
 73dXMQD8JHaetS7MYCbNPjtTOv3/+Zr0i0fhGxigMaa49K/U8CW3ZzCl7Y1Aj6t1WaSpgrj7/ys
 fp1KqzUZpKKLekJR3Nrdn+ro=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 9718eef6ce1bc31d;
	Thu, 17 Dec 2026 02:56:53 +0000
X-Mizu-Trace-ID: 9718eef6ce1bc31d
X-Migadu-Flow: FLOW_OUT
Message-ID: <810521ae-6447-4e51-807c-316f350e9059@linux.dev>
Date: Thu, 17 Dec 2026 11:56:37 +0900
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
Subject: Re: [PATCH net-next v2 2/6] ipv4: avoid a stack canary in
 ip_finish_output2()
To: Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, Simon Horman <horms@kernel.org>,
 David Laight <david.laight.linux@gmail.com>, Gang Yan <gang.yan@linux.dev>,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Matthieu Baerts
 <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>,
 Geliang Tang <geliang@kernel.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Stanislav Fomichev <sdf@fomichev.me>,
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, mptcp@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 Xuanqiang Luo <luoxuanqiang@kylinos.cn>
References: <20261214020143.1677305-1-xuanqiang.luo@linux.dev>
 <20261214020143.1677305-3-xuanqiang.luo@linux.dev>
 <CAL4Wiiqwnv0wz5kFkaSm9=HQNC8-rkbvuFg5DtdkeFCsf9nASQ@mail.gmail.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <CAL4Wiiqwnv0wz5kFkaSm9=HQNC8-rkbvuFg5DtdkeFCsf9nASQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026/12/17 at 3:11 Eric Dumazet wrote:
> Le lun. 14 déc. 2026 à 03:03, Xuanqiang Luo <xuanqiang.luo@linux.dev> a écrit :
>>
>> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>>
>> ip_neigh_gw4() passes the address of its by-value @daddr argument to
>> __neigh_create() when the lockless lookup finds no neighbour.
>>
>> Once inlined, this forces a stack canary (CONFIG_STACKPROTECTOR_STRONG=y)
>> into its callers, ip_finish_output2() being the one in the transmit path
>> of every IPv4 packet, although creating a neighbour is rare compared to
>> finding one.
>>
>> Change ip_neigh_gw4() to take a pointer to the address, like
>> ip_neigh_gw6(). All callers have the address in the route, in the packet,
>> in static storage or in another object that is not on their stack.
>>
>> Call it only once in ip_neigh_for_gw() and ipv4_dst_neigh_lookup(), so
>> that the lookup and the creation are no longer inlined twice there.
>>
>> Change the type of ipv4_nh in struct bpf_nh_params to __be32, since its
>> address is now given to ip_neigh_gw4().
>>
>> Note that skb_do_redirect() and nf_flow_offload_ip_hook() still need a
>> canary for other reasons.
>>
>> $ scripts/bloat-o-meter -t vmlinux.old vmlinux.new
>> add/remove: 0/0 grow/shrink: 1/5 up/down: 3/-769 (-766)
>> Function                                     old     new   delta
>> nf_flow_offload_ip_hook                     2065    2068      +3
>> ip_do_fragment                              1441    1425     -16
>> skb_do_redirect                             4529    4446     -83
>> ipv4_dst_neigh_lookup                        684     587     -97
>> vrf_finish_output                           1614    1345    -269
>> ip_finish_output2                           1775    1471    -304
>> Total: Before=24077656, After=24076890, chg -0.00%
>>
>> Reviewed-by: Simon Horman <horms@kernel.org>
>> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>> ---
>>  include/linux/filter.h           |  2 +-
>>  include/net/route.h              | 16 ++++++++--------
>>  net/core/filter.c                |  6 ++++--
>>  net/ipv4/route.c                 | 15 +++++++--------
>>  net/netfilter/nf_flow_table_ip.c |  4 +++-
>>  5 files changed, 23 insertions(+), 20 deletions(-)
>>
>> diff --git a/include/linux/filter.h b/include/linux/filter.h
>> index 84d770aea722..71002d80b91d 100644
>> --- a/include/linux/filter.h
>> +++ b/include/linux/filter.h
>> @@ -871,7 +871,7 @@ struct bpf_skb_data_end {
>>  struct bpf_nh_params {
>>         u32 nh_family;
>>         union {
>> -               u32 ipv4_nh;
>> +               __be32 ipv4_nh;
>>                 struct in6_addr ipv6_nh;
>>         };
>>  };
>> diff --git a/include/net/route.h b/include/net/route.h
>> index 3fccd31eb74d..1571e1c6082c 100644
>> --- a/include/net/route.h
>> +++ b/include/net/route.h
>> @@ -406,15 +406,15 @@ static inline int ip4_dst_hoplimit(const struct dst_entry *dst)
>>  }
>>
>>  static inline struct neighbour *ip_neigh_gw4(struct net_device *dev,
>> -                                            __be32 daddr)
>> +                                            const __be32 *daddr)
>>  {
>>         struct neighbour *neigh;
>>
>> -       neigh = __ipv4_neigh_lookup_noref(dev, (__force u32)daddr);
>> +       neigh = __ipv4_neigh_lookup_noref(dev, (__force u32)*daddr);
>>         if (unlikely(!neigh)) {
>>                 struct neigh_table *tbl = arp_table(dev_net(dev));
>>
>> -               neigh = __neigh_create(tbl, &daddr, dev, false);
>> +               neigh = __neigh_create(tbl, daddr, dev, false);
>>         }
> 
> I think Sashiko is right on this one [1].
> 
> rt->rt_gw4 can be changed while we only hold rcu_read_lock():
> when an ICMP redirect is received, update_or_create_fnhe() calls
> fill_route_from_fnhe() on the cached fnhe_rth_input / fnhe_rth_output
> routes, and rt->rt_gw4 is overwritten in place, under fnhe_lock.
> 
> Before this patch, rt->rt_gw4 was read once, and both the lookup and
> ___neigh_create() were using this private copy.
> 
> After it, ___neigh_create() reads rt->rt_gw4 again, in
> trace_neigh_create() and more importantly in
> 
> memcpy(n->primary_key, pkey, key_len);
> 
> key_len is not a constant, so nothing guarantees a single 4-byte load
> here. In theory we could insert in arp_tbl a neighbour for an address
> that is neither the old gateway nor the new one.
> 
> The window is tiny, but there is no good reason to add this, and a much
> smaller patch avoids both the canary and the issue.
> 
> Please keep the current ip_neigh_gw4(dev, __be32 daddr) prototype, and
> only move the slow path out of line, something like (untested):
> 
> /* net/ipv4/arp.c */
> struct neighbour *ip_neigh_gw4_create(struct net_device *dev, __be32 daddr)
> {
> return __neigh_create(arp_table(dev_net(dev)), &daddr, dev, false);
> }
> EXPORT_SYMBOL(ip_neigh_gw4_create);
> 
> /* include/net/route.h */
> static inline struct neighbour *ip_neigh_gw4(struct net_device *dev,
>     __be32 daddr)
> {
> struct neighbour *neigh;
> 
> neigh = __ipv4_neigh_lookup_noref(dev, (__force u32)daddr);
> if (unlikely(!neigh))
> neigh = ip_neigh_gw4_create(dev, daddr);
> 
> return neigh;
> }
> 
> (The export is needed, ip_neigh_gw4() and ip_neigh_for_gw() are used
> from modules.)
> 
> The address of @daddr is only taken in the out of line helper, so
> ip_finish_output2() and friends no longer need a canary, and the
> creation path is no longer duplicated in each caller.
> 
> Then there is no need for:
> 
> - the static const __be32 in bpf_out_neigh_v4()
> - the bpf_nh_params.ipv4_nh type change
> - open-coding rt_nexthop() in nf_flow_queue_xmit4()
> - the changes in ipv4_dst_neigh_lookup()
> 
> Calling ip_neigh_gw4() once in ip_neigh_for_gw() is still fine if this
> helps the generated code, but this could be a separate patch.
> 
> [1] https://lore.kernel.org/netdev/179744053738.3136.4752608148687368101@kernel.org/
> 
> pw-bot: cr

Makes sense, I missed the in-place rt_gw4 update from ICMP redirect.
I'll switch to ip_neigh_gw4_create() (marked noinline) in v3.

Thanks!
Xuanqiang
